From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.license-expression: fix build
Date: Sat, 21 Sep 2019 16:58:52 +0000
Message-ID: <69211.rc326866888@nixpkgs.nixlore.dev>
In-Reply-To: <69211.patch.b640dbd00877@nixpkgs.nixlore.dev>
References: <69211@nixpkgs.nixlore.dev> <69211.patch.b640dbd00877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69211#discussion_r326866888
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/license-expression/default.nix b/pkgs/development/python-modules/license-expression/default.nix
> @@ -12,6 +12,7 @@ buildPythonPackage rec {
>      rev = "v${version}";
>      sha256 = "0q8sha38w7ajg7ar0rmbqrwv0n58l8yzyl96cqwcbvp578fn3ir0";
>    };
> +  postPatch = "patchShebangs .";

This could be dangerous, can we patch the exact file that needs it's shebang fixed?
If you want to see what files it patches do
```
nix-shell -A pythonPackages.license-expression
unpackPhase
cd $archive_path
patchPhase # or patchShebangs .
```
