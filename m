From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dart: 1.24.3 -> 2.0.0
Date: Tue, 11 Sep 2018 15:44:37 +0000
Message-ID: <46526.rc216718994@nixpkgs.nixlore.dev>
In-Reply-To: <46526.patch.52200df68d14@nixpkgs.nixlore.dev>
References: <46526@nixpkgs.nixlore.dev> <46526.patch.52200df68d14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46526#discussion_r216718994
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
> @@ -25,6 +25,14 @@ let
>        url = "${stable}/${version}/sdk/dartsdk-linux-ia32-release.zip";
>        sha256 = "d67b8f8f9186e7d460320e6bce25ab343c014b6af4b2f61369ee83755d4da528";
>      };
> +    "2.0.0-x86_64-linux" = fetchurl {
> +      url = "{$stable}/${version}/sdk/dartsdk-linux-x64-release.zip";

You have a small syntax error there ;)

The `$` of the `stable` part isn't where it should be.
