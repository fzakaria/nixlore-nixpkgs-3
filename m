From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Even more android fixes
Date: Sat, 23 Jun 2018 16:37:56 +0000
Message-ID: <42412.rc197616904@nixpkgs.nixlore.dev>
In-Reply-To: <42412.patch.73e2f608377a@nixpkgs.nixlore.dev>
References: <42412@nixpkgs.nixlore.dev> <42412.patch.73e2f608377a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42412#discussion_r197616904
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libiconv/default.nix
> @@ -1,15 +1,18 @@
> -{ stdenv, appleDerivation, autoreconfHook, targetPlatform, enableStatic ? targetPlatform.isiOS }:
> +{ stdenv, appleDerivation, lib, autoreconfHook, targetPlatform
> +, enableStatic ? targetPlatform.isiOS
> +, enableShared ? !targetPlatform.isiOS }:

can the `}:` be on its own line?
