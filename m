From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] topgrade: fix, add darwin Foundation framework
Date: Thu, 16 Jan 2020 13:51:22 +0000
Message-ID: <77700.rc367427073@nixpkgs.nixlore.dev>
In-Reply-To: <77700.patch.212e7ea2f181@nixpkgs.nixlore.dev>
References: <77700@nixpkgs.nixlore.dev> <77700.patch.212e7ea2f181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77700#discussion_r367427073
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/topgrade/default.nix b/pkgs/tools/misc/topgrade/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, rustPlatform }:
> +{ stdenv, fetchFromGitHub, rustPlatform, Foundation }:

Nit: we can add `lib` here and replace all `stdenv.lib` references with `lib`.

```suggestion
{ stdenv, lib, fetchFromGitHub, rustPlatform, Foundation }:
```
