From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: PCRE and LUA support as configurable options
Date: Fri, 24 Mar 2017 06:48:51 +0000
Message-ID: <24248.rc107843429@nixpkgs.nixlore.dev>
In-Reply-To: <24248.rc107796299@nixpkgs.nixlore.dev>
References: <24248@nixpkgs.nixlore.dev> <24248.rc107796299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24248#discussion_r107843429
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/haproxy/default.nix b/pkgs/tools/networking/haproxy/default.nix
> @@ -1,4 +1,8 @@
> -{ stdenv, pkgs, fetchurl, openssl, zlib }:
> +{ useLua ? false

Interesting, I haven't thought that this would be possible. But I haven't read up on scoping in nix.
So this would result into a function header looking like this:
``` nix
{ useLua ? !stdenv.isDarwin
, usePcre ? true
, stdenv, fetchurl
, openssl, zlib, lua5_3 ? null, pcre ? null
}:
# …
```
`lua5_3 ? null` and `pcre ? null` look a bit strange to me but it compiles alright.

Is there anything additionally to do, to avoid recompilation when e.g. `pcre` changes although `usePcre = false`?
