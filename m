From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: PCRE and LUA support as configurable options
Date: Fri, 24 Mar 2017 23:08:40 +0000
Message-ID: <24248.rc108015841@nixpkgs.nixlore.dev>
In-Reply-To: <24248.rc107796299@nixpkgs.nixlore.dev>
References: <24248@nixpkgs.nixlore.dev> <24248.rc107796299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24248#discussion_r108015841
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/haproxy/default.nix b/pkgs/tools/networking/haproxy/default.nix
> @@ -1,4 +1,8 @@
> -{ stdenv, pkgs, fetchurl, openssl, zlib }:
> +{ useLua ? false

Nothing will rebuild if `pcre` is not used in the derivation when `usePcre` is disabled. Adding a default for the optional packages is not strictly necessary but it makes it easier to import the file directly, another thing that's usually added in this case is an assert to make sure the package exists when the use option is enabled.

```nix
{ stdenv, openssl, zlib
, usePcre ? true, pcre ? null
, useLua ? !stdenv.isDarwin, lua ? null
}:

assert usePcre -> pcre != null;
assert useLua -> lua != null;
# ...
```
