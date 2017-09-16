From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Sat, 16 Sep 2017 22:58:34 +0000
Message-ID: <29392.c329999871@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-329999871
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried wrapping polari but for some reason it tries to find the library in `$out/lib` instead of `$out/lib/polari` where it is stored:
```
 $ result/bin/polari 

** (.:12632): WARNING **: Failed to load shared library '/nix/store/mlfxkrkkw8kxp9kr4qmf99dmd5mrcfnz-polari-3.26.0/lib/libpolari-1.0.so' referenced by the typelib: /nix/store/mlfxkrkkw8kxp9kr4qmf99dmd5mrcfnz-polari-3.26.0/lib/libpolari-1.0.so: cannot open shared object file: No such file or directory

(.:12632): Gjs-WARNING **: JS ERROR: Error: Unsupported type void, deriving from fundamental void
@resource:///org/gnome/Polari/js/mainWindow.js:117:1
@resource:///org/gnome/Polari/js/application.js:12:7
@resource:///org/gnome/Polari/js/main.js:18:7
start@resource:///org/gnome/gjs/modules/package.js:205:5
@<main>:1:1

** Message: Execution of start() threw exception: JS_EvaluateScript() failed
```
Edit: I am running the following code to make sure there are no libraries missing from rpath:
```fish
for elf in result/bin/.*-wrapped result/libexec/.*-wrapped result/lib/**.so
    ldd -r "$elf" | grep 'not found'
end
```
