From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicon: init at unstable-2018-08-10
Date: Fri, 22 Mar 2019 18:55:52 +0000
Message-ID: <58128.rc268300181@nixpkgs.nixlore.dev>
In-Reply-To: <58128.patch.fd898f66949e@nixpkgs.nixlore.dev>
References: <58128@nixpkgs.nixlore.dev> <58128.patch.fd898f66949e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58128#discussion_r268300181
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bicon/default.nix b/pkgs/applications/misc/bicon/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  fetchFromGitHub,
> +  autoreconfHook,
> +  pkg-config,
> +  perl,
> +  fribidi,
> +  kbd,
> +  xkbutils
> +}:

(Ignore this comment if you want and no one else is bothered.)

A common style for *set pattern functions* is to place the comma in front of the newlines, instead of at the end:

```
{ stdenv
, fetchFromGitHub
, autoreconfHook
# ...
, xkbutils
}
```

One non-obvious thing this causes is that adding a new attribute to the set will not require appending a comma to the end of the last attribute.
