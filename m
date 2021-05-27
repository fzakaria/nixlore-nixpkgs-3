From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Thu, 27 May 2021 15:20:56 +0000
Message-ID: <86967.rc640728205@nixpkgs.nixlore.dev>
In-Reply-To: <86967.patch.b07602a604d6@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev> <86967.patch.b07602a604d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#discussion_r640728205
X-GitHub-Login: dotlambda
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

There is definitely no reason to normalise `a` because `a` "is a prefix of" `a'`.
I really think normalising doesn't make it more correct, just harder to read. But it would be nice ti hear other people's opinions.
