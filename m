From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Tue, 08 Jun 2021 09:23:25 +0000
Message-ID: <86967.rc647273187@nixpkgs.nixlore.dev>
In-Reply-To: <86967.patch.b07602a604d6@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev> <86967.patch.b07602a604d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#discussion_r647273187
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

Thanks for doing this! I just have a small stylistic suggestion, but other than that, I think this looks ready to be merged.
```suggestion
    in
      hasPrefix a'.mountPoint b'.device
      || hasPrefix a'.mountPoint b'.mountPoint
      || any (hasPrefix a'.mountPoint) b'.depends;
```
