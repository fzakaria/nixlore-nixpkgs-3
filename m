From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add predictable-interface-names.nix
Date: Mon, 29 Jan 2018 02:41:41 +0000
Message-ID: <34305.rc164326704@nixpkgs.nixlore.dev>
In-Reply-To: <34305.patch.59659069bcb8@nixpkgs.nixlore.dev>
References: <34305@nixpkgs.nixlore.dev> <34305.patch.59659069bcb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34305#discussion_r164326704
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/predictable-interface-names.nix b/nixos/tests/predictable-interface-names.nix
> @@ -0,0 +1,27 @@
> +{ system ? builtins.currentSystem
> +, pkgs ? import ../.. { inherit system; }
> +}:
> +with import ../lib/testing.nix { inherit system; };
> +let boolToString = x: if x then "yes" else "no"; in
> +let testWhenSetTo = predictable: withNetworkd:
> +makeTest {
> +  name = "predictableInterfaceNames-${boolToString predictable}-with-networkd-${boolToString withNetworkd}";

I would like these attribute names to be more descriptive.
Instead of `yes` and `no` I think we should do something along these lines:

`"predictableInterfaceNames-${lib.optionalString (!predictable) "un"}predictable${lib.optionalString withNetworkd "-with-networkd"}"`
