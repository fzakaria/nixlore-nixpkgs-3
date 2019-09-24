From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkd: disallow useDHCP
Date: Tue, 24 Sep 2019 12:10:30 +0000
Message-ID: <69302.rc327577164@nixpkgs.nixlore.dev>
In-Reply-To: <69302.rc327549868@nixpkgs.nixlore.dev>
References: <69302@nixpkgs.nixlore.dev> <69302.rc327549868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69302#discussion_r327577164
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -72,6 +72,7 @@ let
>    testCases = {
>      loopback = {
>        name = "Loopback";
> +      machine.networking.useDHCP = false;

We now assert `useDHCP` to be false in conjunction with networkd, I didn't want to change the whole test suite that for the most part doesn't use networkd.
