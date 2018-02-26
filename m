From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: Fix cross-compilation
Date: Mon, 26 Feb 2018 16:59:26 +0000
Message-ID: <35520.rc170661781@nixpkgs.nixlore.dev>
In-Reply-To: <35520.rc170440568@nixpkgs.nixlore.dev>
References: <35520@nixpkgs.nixlore.dev> <35520.rc170440568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35520#discussion_r170661781
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -135,6 +135,8 @@ let
>        inherit overrides;
>  
>        inherit cc;
> +
> +      isCross = targetPlatform != buildPlatform;

@shlevy Actually I've been purposely resisting doing anything like that.

The concept of three platform parameters (Build, Host, and Target) is nasty (the target platform really ought not to exist), but when people try to package existing legacy software without understanding those three, the results can be quite confusing. (I had to sort out lots of that from earlier cross attempts.)

Not having an `isCross` forces people to understand the 3 before doing anything, which while annoying, prevents that issue. I wish I had a less hostile solution, but I haven't thought of any. Thoughts?
