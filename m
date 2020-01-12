From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Sun, 12 Jan 2020 04:42:34 +0000
Message-ID: <74091.rc365557391@nixpkgs.nixlore.dev>
In-Reply-To: <74091.patch.540255af05ab@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev> <74091.patch.540255af05ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#discussion_r365557391
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mlflow-server/default.nix b/pkgs/servers/mlflow-server/default.nix
> @@ -0,0 +1,34 @@
> +{lib, python3Packages, writeText}:

for applications, you should just import the interpreter, then access the package set through the pkgs attr
```suggestion
{lib, python, writeText}:
```
see other comments for setting python version

also, you can use an alias to not repeat yourself so much
```suggestion
{lib, python, writeText}:

let
  py = python.pkgs
in
```
