From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gleam: 0.6.0 -> 0.7.1
Date: Mon, 02 Mar 2020 10:30:14 +0000
Message-ID: <81501.rc386311201@nixpkgs.nixlore.dev>
In-Reply-To: <81501.patch.ca85e7a20197@nixpkgs.nixlore.dev>
References: <81501@nixpkgs.nixlore.dev> <81501.patch.ca85e7a20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81501#discussion_r386311201
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gleam/default.nix b/pkgs/development/compilers/gleam/default.nix
> @@ -1,19 +1,19 @@
> -{ stdenv, rustPlatform, fetchFromGitHub, Security }:
> +{pkgs,  stdenv, rustPlatform, fetchFromGitHub, Security }:

I don't see any usage of `pkgs` in this file. In nixpkgs, each derivation is called (in `pkgs/top-level/all-packages.nix`) as

```nix
{
  name = callPackage /path/to/derivation { };
}
```

where `callPackage` allows to select dependencies via derivation arguments. Thus, you can skip `pkgs`. If there is any reason for why it is added here, please let me know!
