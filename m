From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add shamilton to maintainers
Date: Sat, 16 May 2020 11:54:40 +0000
Message-ID: <87935.rc426147003@nixpkgs.nixlore.dev>
In-Reply-To: <87935.patch.36dd31501ab2@nixpkgs.nixlore.dev>
References: <87935@nixpkgs.nixlore.dev> <87935.patch.36dd31501ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87935#discussion_r426147003
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -0,0 +1,42 @@
> +{
> +  pkgs ? import <nixpkgs> {}

default arguments shouldn't be used within nixpkgs. please use something like
```
{
  lib,
  stdenv,
  makeWrapper,
  fetchFromGithub,
  fakeSha256
  cmake,
  pkg-config,
  cryptopp,
  qtbase,
}:
```
