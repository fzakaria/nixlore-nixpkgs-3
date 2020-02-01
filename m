From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests: Port more tests
Date: Sat, 01 Feb 2020 22:16:52 +0000
Message-ID: <78556.rc373805487@nixpkgs.nixlore.dev>
In-Reply-To: <78556.patch.5ae9820ea4f9@nixpkgs.nixlore.dev>
References: <78556@nixpkgs.nixlore.dev> <78556.patch.5ae9820ea4f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78556#discussion_r373805487
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/keymap.nix b/nixos/tests/keymap.nix
> @@ -29,54 +29,72 @@ let
> [...]
> -    perlStr = val: "'${escape ["'" "\\"] val}'";
> +    perlStr = val: "\n            \"${val}\",";
>      lq = length combinedTests.qwerty;
>      le = length combinedTests.expect;
>      msg = "length mismatch between qwerty (${toString lq}) and expect (${toString le}) lists!";
> -    send   = concatMapStringsSep ", " perlStr combinedTests.qwerty;
> -    expect = if (lq == le) then concatStrings combinedTests.expect else throw msg;
> +    send   = "(" + concatMapStrings perlStr combinedTests.qwerty + "\n        )";

This is used down in a loop in python. Can't we just do more of that in python, instead of doing it in nix and then interpolating it into python?
