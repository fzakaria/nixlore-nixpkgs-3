From: "pinktrink" <pinktrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.strings.intersperse` -> `lib.lists.intersperse`.
Date: Sat, 07 Dec 2019 03:37:21 +0000
Message-ID: <75102.rc355097037@nixpkgs.nixlore.dev>
In-Reply-To: <75102.rc354887222@nixpkgs.nixlore.dev>
References: <75102@nixpkgs.nixlore.dev> <75102.rc354887222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75102#discussion_r355097037
X-GitHub-Login: pinktrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -3,6 +3,7 @@
>  let
>  
>  inherit (builtins) length;
> +inherit (lib.lists) intersperse;

It seems that only `lib.strings.concatStringsSep` depends on `intersperse` in the case that `builtins.concatStringSep` doesn't exist.

Are you suggesting that we keep `lib.strings.intersperse` and put it behind `lib.trivial.warn`?
