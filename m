From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Thu, 27 May 2021 15:27:13 +0000
Message-ID: <86967.rc640733779@nixpkgs.nixlore.dev>
In-Reply-To: <86967.rc640728205@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev> <86967.rc640728205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#discussion_r640733779
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -14,8 +14,20 @@ rec {
> [...]
> +                                  };
> +
> +      a' = normalise a;
> +      b' = normalise b;
> +
> +    in hasPrefix a'.mountPoint b'.device
> +    || hasPrefix a'.mountPoint b'.mountPoint
> +    || any (dependency: hasPrefix a'.mountPoint dependency) b'.depends;

That would give false positives: `/aaa` is not a parent of `/aaaa`, but it would be handled as one without `normalise`
