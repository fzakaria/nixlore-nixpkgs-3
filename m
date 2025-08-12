From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Tue, 12 Aug 2025 13:16:11 +0000
Message-ID: <371092.rc2269813664@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.7b1703988bee@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.7b1703988bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2269813664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250812131611.rjqKVJ5kdxHyOnrft39iKTnNxq7lxN1t-v8-DbelFnM@z>

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -241,7 +243,8 @@ let
>              (
>                isAndroid
>                || isGnu
> -              || isMusl # Linux (allows multiple libcs)
> +              || isMusl
> +              || isMlibc # Linux (allows multiple libcs)

The comment should probably stay at musl, right?
