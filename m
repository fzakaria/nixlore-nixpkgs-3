From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests: Port more tests
Date: Sat, 01 Feb 2020 22:16:15 +0000
Message-ID: <78556.rc373805443@nixpkgs.nixlore.dev>
In-Reply-To: <78556.patch.5ae9820ea4f9@nixpkgs.nixlore.dev>
References: <78556@nixpkgs.nixlore.dev> <78556.patch.5ae9820ea4f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78556#discussion_r373805443
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/keymap.nix b/nixos/tests/keymap.nix
> @@ -29,54 +29,72 @@ let
>  
>    mkKeyboardTest = layout: { extraConfig ? {}, tests }: with pkgs.lib; let
>      combinedTests = foldAttrs (acc: val: acc ++ val) [] (builtins.attrValues tests);
> -    perlStr = val: "'${escape ["'" "\\"] val}'";
> +    perlStr = val: "\n            \"${val}\",";

This probably shouldn't be called perlStr anymore ;-)
