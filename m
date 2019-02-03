From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick: Converting from PDFs is broken with imagemagickBig (--with-gslib)
Date: Sun, 03 Feb 2019 11:17:24 +0000
Message-ID: <55118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55118
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug is specific to NixOS and concerns all versions of `imageMagickBig`.

## Reproduce
```bash
showBug='
  # Create simple demo PDF
  convert -size 40x20 xc:white -font "DejaVu-Sans" -annotate +0+10 "demo" a.pdf
  # This fails with output "Aborted"
  convert a.pdf b.png
'
nix run -f channel:nixos-unstable imagemagick7Big -c bash -c "
  tmpDir=$(mktemp -d)
  trap \"rm -rf $tmpDir\" EXIT
  cd $tmpDir
  $showBug
"
```
The error also appears with `ImageMagic 6` (`imagemagickBig`).

Running `convert -debug all a.pdf b.png` gives more details ([full debug output](https://gist.githubusercontent.com/erikarvstedt/1486b457a3da207087712bf480899def/raw/5f5bbe6f05336556d68df39b83d75c3b3f05f974/imagemagick-bug-output.txt)).

This bug doesn't appear on other Linux distros that provide `--with-gslib` ImageMagick distributions, like Alpine or Arch (`imagemagick-full`).

## Workaround

Use `imagemagick` instead of `imagemagickBig` while ghostscript is in `PATH`. This way, the `gs` binary is used instead of the broken `gslib`.

## Debug
GDB reveals a segfault triggered by `lcms2`, via `ghostscript`:
```bash
read -d '' src <<'EOF'
let
  pkgs17_09 = builtins.fetchTarball {
    url = https://github.com/NixOS/nixpkgs-channels/archive/14f9ee66e63077539252f8b4550049381a082518.tar.gz;
    sha256 = "1wn7nmb1cqfk2j91l3rwc6yhimfkzxprb8wknw5wi57yhq9m6lv1";
  };
  pkgs18_03 = builtins.fetchTarball {
    url = https://github.com/NixOS/nixpkgs-channels/archive/138f2cc707d7ee13d93c86db3285460e244c402c.tar.gz;
    sha256 = "0h49j1cbnccqx996x80z7na9p7slnj9liz646s73s55am8wc9q8q";
  };
  pkgs18_09 = builtins.fetchTarball {
    url = https://github.com/NixOS/nixpkgs-channels/archive/168cbb39691cca2822ce1fdb3e8c0183af5c6d0d.tar.gz;
    sha256 = "0fqasswfqrz2rbag9bz17j8y7615s0p9l23cw4sk2f384gk0zf6c";
  };
  pkgsUnstable = builtins.fetchTarball {
    url = https://github.com/NixOS/nixpkgs-channels/archive/929cc78363e6878e044556bd291382eab37bcbed.tar.gz;
    sha256 = "1ghzjk6fq8f2aimp23p45awnfzlcqc20sf7p1xp98myis1sqniwb";
  };
# pkgsSrc = pkgs17_09;
# pkgsSrc = pkgs18_03;
# pkgsSrc = pkgs18_09;
  pkgsSrc = pkgsUnstable;
  pkgs = import pkgsSrc {};
in
with (import pkgsUnstable {});
mkShell rec {
  buildInputs = [ gdb ];
  im = pkgs.imagemagick7Big;
  gs = pkgs.ghostscript;
  imDebug = enableDebugging (im.override {
    ghostscript = enableDebugging gs;
  });
  imSrc = im.src;
  gsSrc = runCommand "gsSrc" {} "mkdir $out; tar xfJ ${gs.src} --strip-components=1 -C $out";
}
EOF
nix-shell -E "$src" --run '
# Create demo PDF
$imDebug/bin/convert -size 40x20 xc:white -font "DejaVu-Sans" -annotate +0+10 "demo" /tmp/a.pdf

# Start debugger, show backtrace, quit
gdb -ex=r -ex=bt  -ex="set confirm off" -ex=quit --directory=$imSrc:$gsSrc --args $imDebug/bin/convert /tmp/a.pdf /tmp/a.png
'
```
[Full backtrace](https://gist.github.com/erikarvstedt/ac15b0253c3c5d30e3962da65ea1458f)

The reason for the exception shown in [convert's output](https://gist.githubusercontent.com/erikarvstedt/1486b457a3da207087712bf480899def/raw/5f5bbe6f05336556d68df39b83d75c3b3f05f974/imagemagick-bug-output.txt) is that `ShredFile` tries to delete a temp file which has been previously deleted by an exception handler triggered by the segfault.

Running the above script with older `nixpkgs` versions yields:
- `17.09`: Works without errors
- `18.03`: SIGSEGV in __strlen_sse2 (libc), via liblcms2
          or alternatively: SIGSEV in pthread_mutex_destroy (libpthread),  via liblcms2, [backtrace](https://gist.github.com/94836de8decaa57aa265f302116dce62)
- `18.09`: SIGSEGV in __memmove_ssse3 (libc), via liblcms2, [backtrace](https://gist.github.com/0672c1ef3ef9fa60ea9835f2d900028b)
- `unstable` (as demonstrated above): SIGSEGV in __memmove_ssse3 or __memmove_avx_unaligned_erms  (libc), via liblcms2, [backtrace](https://gist.github.com/erikarvstedt/ac15b0253c3c5d30e3962da65ea1458f)

cc: @the-kenny

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55118
