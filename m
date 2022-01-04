From: "paulsmith" <paulsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parallels-guest.nix is broken
Date: Tue, 04 Jan 2022 05:40:20 +0000
Message-ID: <31882.c1004541953@nixpkgs.nixlore.dev>
In-Reply-To: <31882@nixpkgs.nixlore.dev>
References: <31882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31882#issuecomment-1004541953
X-GitHub-Login: paulsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those using @wegank's [modified files](https://github.com/NixOS/nixpkgs/issues/31882#issuecomment-753131827) above for installing Parallel Tools and who want clipboard sharing (copy/paste to and from macOS) to work, patch the `prl-tools.nix` file from their repository with:

``` diff
diff --git a/prl-tools.nix b/prl-tools.nix
index d78e0f1..183a760 100644
--- a/prl-tools.nix
+++ b/prl-tools.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
   buildInputs = with xorg; [ stdenv.cc.cc libXrandr libXext libX11 libXcomposite libXinerama ]
     ++ lib.optionals (!libsOnly) [ libXi glib dbus-glib zlib ];
 
+  runtimeDependencies = [ glib xorg.libXrandr ];
+
   inherit libsOnly;
 
   unpackPhase = ''
```

and rebuild nix, then run `prlcp &`, and you should have copy/paste between NixOS and macOS working.

(tl;dr debugging saga) The clue was `/var/log/parallels.nix`, which showed that `prlcp` was trying to load the `libXrandr.so` shared library but failing. It wasn't listed in `ldd`, so I figured it must be trying to `dlopen(3)` it and failing to locate it on any path it was configured for. I located a path in the nix store to a `libXrandr.so` and manually set `LD_LIBRARY_PATH` and re-ran `prlcp`: this time it hung instead of immediately exiting, so, progress. I then ran `prlcp` with strace and looked for any other `.so`s it was trying to open and failing to do so, and after a bit of filtering zeroed in on libgconf-2.so, libgio-2.0.so, libglib-2.0.so, libgobject-2.0.so, which are all from the `glib` package. Again manually setting `LD_LIBRARY_PATH`, this time, success, I was able to copy and paste to and from macOS and NixOS. The only thing left was to do it the "right" way: according to the manual in [the section on `autoPatchelfHook`](https://nixos.org/manual/nixpkgs/stable/#setup-hook-autopatchelfhook), it describes the `runtimeDependencies` variable as a list of additional packages to add to the binary's rpath.

I was motivated to get this to work because I'm using NixOS in a VM on a new M1 MacBook Pro as my main development environment now, and it was the last major hurdle to overcome to have a smooth integration between guest and host.
