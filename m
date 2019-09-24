From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkd: disallow useDHCP
Date: Tue, 24 Sep 2019 12:28:18 +0000
Message-ID: <69302.rc327584987@nixpkgs.nixlore.dev>
In-Reply-To: <69302.rc327549868@nixpkgs.nixlore.dev>
References: <69302@nixpkgs.nixlore.dev> <69302.rc327549868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69302#discussion_r327584987
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -72,6 +72,7 @@ let
>    testCases = {
>      loopback = {
>        name = "Loopback";
> +      machine.networking.useDHCP = false;

Fair - I misread and assumed these change networkd-based tests…

I meant to refer to any networkd-based tests hardcoding `machine.networking.useDHCP`.
