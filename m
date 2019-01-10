From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.pre-commit: 1.11.1 -> 1.14.2
Date: Thu, 10 Jan 2019 01:30:31 +0000
Message-ID: <53465.rc246610689@nixpkgs.nixlore.dev>
In-Reply-To: <53465.patch.02a3a15bfd26@nixpkgs.nixlore.dev>
References: <53465@nixpkgs.nixlore.dev> <53465.patch.02a3a15bfd26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53465#discussion_r246610689
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/pre-commit/default.nix b/pkgs/applications/version-management/git-and-tools/pre-commit/default.nix
> @@ -1,11 +1,11 @@
>  { stdenv, python3Packages }:
>  with python3Packages; buildPythonApplication rec {
>    pname = "pre_commit";
> -  version = "1.11.1";
> +  version = "1.13.0";
>  
>    src = fetchPypi {
>      inherit pname version;

```suggestion
    pname = "pre_commit";
    inherit version;
```

Because `pname` in the url is formatted like this.
