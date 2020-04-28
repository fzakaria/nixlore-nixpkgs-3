From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: use clang for C compiler on Darwin
Date: Tue, 28 Apr 2020 21:04:58 +0000
Message-ID: <86223.rc416921669@nixpkgs.nixlore.dev>
In-Reply-To: <86223.rc416794556@nixpkgs.nixlore.dev>
References: <86223@nixpkgs.nixlore.dev> <86223.rc416794556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86223#discussion_r416921669
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -63,6 +63,8 @@ in lib.init bootStages ++ [
>               # `tryEval` wouldn't catch, wrecking accessing previous stages
>               # when there is a C compiler and everything should be fine.
>               then throw "no C compiler provided for this platform"
> +           else if crossSystem.isDarwin

That's possible but it would require nixpkgs to support Darwin as a cross target with a non-Darwin build platform, and I don't know if that's the case? I wasn't able to build a cc toolchain for it when I tried, anyway.
