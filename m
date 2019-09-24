From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkd: disallow useDHCP
Date: Tue, 24 Sep 2019 10:55:52 +0000
Message-ID: <69302.rc327549868@nixpkgs.nixlore.dev>
In-Reply-To: <69302.patch.c26c6241eae9@nixpkgs.nixlore.dev>
References: <69302@nixpkgs.nixlore.dev> <69302.patch.c26c6241eae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69302#discussion_r327549868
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

can't we just strip all lines setting `networking.useDHCP = false;` in the tests, if we set it for each interface?
