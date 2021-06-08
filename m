From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Tue, 08 Jun 2021 18:18:02 +0000
Message-ID: <86967.rc647689052@nixpkgs.nixlore.dev>
In-Reply-To: <86967.rc647273187@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev> <86967.rc647273187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#discussion_r647689052
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -14,8 +14,30 @@ rec {
> [...]
> +                                  };
> +
> +      a' = normalise a;
> +      b' = normalise b;
> +
> +    in hasPrefix a'.mountPoint b'.device
> +    || hasPrefix a'.mountPoint b'.mountPoint
> +    || any (dependency: hasPrefix a'.mountPoint dependency) b'.depends;

@jakobrs It ended up in the wrong commit and is still missing the formatting. While the indentation means the `hasPrefix` lines don't line up as neatly, it shows more clearly on a quick glance what belongs to the expression, separating it from the `let .. in`.
