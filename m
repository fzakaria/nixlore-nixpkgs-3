From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeswitch: expose compilation option to enable postgres support
Date: Wed, 30 Jan 2019 22:50:39 +0000
Message-ID: <54593.rc252471179@nixpkgs.nixlore.dev>
In-Reply-To: <54593.patch.efc6258ddf1c@nixpkgs.nixlore.dev>
References: <54593@nixpkgs.nixlore.dev> <54593.patch.efc6258ddf1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54593#discussion_r252471179
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sip/freeswitch/default.nix b/pkgs/servers/sip/freeswitch/default.nix
> @@ -2,9 +2,14 @@
> [...]
>  
> +, postgresql
> +, enablePostgres ? true
> +
>  , SystemConfiguration
>  }:
>  
> +with stdenv.lib;

Note that you use `with stdenv.lib;` twice.

You may add `lib` as derivation input (next to `stdenv`), and refer as `lib.optionals` in all other places. This is probably better alternative than just remove second duplicate.
