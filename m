From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Py3 adb shell
Date: Fri, 03 Jan 2020 17:31:07 +0000
Message-ID: <76260.rc362893376@nixpkgs.nixlore.dev>
In-Reply-To: <76260.patch.0779bcf9637d@nixpkgs.nixlore.dev>
References: <76260@nixpkgs.nixlore.dev> <76260.patch.0779bcf9637d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76260#discussion_r362893376
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/androidtv/default.nix b/pkgs/development/python-modules/androidtv/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, pytest, adb-shell, pure-python-adb }:

```suggestion
{ lib, buildPythonPackage, fetchFromGitHub, isPy27, pytest, adb-shell, pure-python-adb }:
```

```
error: while evaluating anonymous function at /home/jon/.cache/nixpkgs-review/pr-76260/nixpkgs/lib/meta.nix:46:54, called from undefined position:
while evaluating 'isDerivation' at /home/jon/.cache/nixpkgs-review/pr-76260/nixpkgs/lib/attrsets.nix:305:18, called from /home/jon/.cache/nixpkgs-review/pr-76260/nixpkgs/lib/meta.nix:46:62:
while evaluating 'callPackageWith' at /home/jon/.cache/nixpkgs-review/pr-76260/nixpkgs/lib/customisation.nix:117:35, called from /home/jon/.cache/nixpkgs-review/pr-76260/nixpkgs/pkgs/top-level/python-packages.nix:1439:15:
while evaluating 'makeOverridable' at /home/jon/.cache/nixpkgs-review/pr-76260/nixpkgs/lib/customisation.nix:67:24, called from /home/jon/.cache/nixpkgs-review/pr-76260/nixpkgs/lib/customisation.nix:121:8:
undefined variable 'isPy27' at /home/jon/.cache/nixpkgs-review/pr-76260/nixpkgs/pkgs/development/python-modules/androidtv/default.nix:18:22
```
