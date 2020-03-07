From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creddump: init at 0.3
Date: Sat, 07 Mar 2020 11:52:17 +0000
Message-ID: <78483.rc389249477@nixpkgs.nixlore.dev>
In-Reply-To: <78483.rc383029858@nixpkgs.nixlore.dev>
References: <78483@nixpkgs.nixlore.dev> <78483.rc383029858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78483#discussion_r389249477
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/creddump/default.nix b/pkgs/tools/security/creddump/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchFromGitHub, python27, python27Packages }:
> +
> +python27Packages.buildPythonApplication rec {
> +  pname = "creddump";
> +  version = "0.3";

If there are no releases at https://github.com/moyix/creddump/releases, then what is the meaning of this? Ususally, with unstable versions of package in Nixpkgs, we use:

```suggestion
  version = "unstable-${date of last commit}";
```
