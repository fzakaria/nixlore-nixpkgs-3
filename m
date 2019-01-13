From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dmd and dub, unable to run application
Date: Sun, 13 Jan 2019 17:33:00 +0000
Message-ID: <53885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53885
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
milan@nixos> cat default.nix                                                                                                ~/dev/dlang
   with import <nixpkgs> {}; {
     dlangEnv = stdenv.mkDerivation {
       name = "dlang";
       buildInputs = [ stdenv dmd dtools dub curl ];
       
       # So VIM dlang plugin can find dcd-server and dcd-client for code completion
       _PATH = "/home/milan/dev/dlang/DCD/bin/";
       # So dub generated applications find libphobos2.so.x.xx
       LD_LIBRARY_PATH = "${dmd}/lib";
     };
   }

nix-shell .
dub fetch drepl
dub run drepl
cannot run drepl, libphobos2.so.0.81.2 not found
```
### Steps to reproduce

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53885
