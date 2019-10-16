From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atheme: init at 7.2.10-r2
Date: Wed, 16 Oct 2019 19:37:35 +0000
Message-ID: <71247.rc335670514@nixpkgs.nixlore.dev>
In-Reply-To: <71247@nixpkgs.nixlore.dev>
References: <71247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71247#discussion_r335670514
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/atheme/default.nix b/pkgs/servers/atheme/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig git gettext ];
> +  buildInputs = [ libmowgli ];
> +
> +  src = fetchgit {
> +    url = "https://github.com/atheme/atheme.git";
> +    rev = "v${version}";
> +    sha256 = "1ljlaplx58chvvzbqlr34hfm9p4rfycxr8y2c258i8mrfl8fdlsg";

The sha256 hash does not seem to be correct.

```
hash mismatch in fixed-output derivation '/nix/store/xd440n7z5lld78hbhygn6ldrkaxf8jbs-atheme':
  wanted: sha256:1ljlaplx58chvvzbqlr34hfm9p4rfycxr8y2c258i8mrfl8fdlsg
  got:    sha256:161r6xjx8gjramnznmn33d0cbcz3mh7dxrxp6kfrzh16759qa4g7
```
