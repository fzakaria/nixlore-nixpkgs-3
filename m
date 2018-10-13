From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Store secrets in files rather than the store
Date: Sat, 13 Oct 2018 18:03:27 +0000
Message-ID: <31358.rc224967442@nixpkgs.nixlore.dev>
In-Reply-To: <31358.patch.f2fb706d19a7@nixpkgs.nixlore.dev>
References: <31358@nixpkgs.nixlore.dev> <31358.patch.f2fb706d19a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31358#discussion_r224967442
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -368,7 +350,7 @@ in {
>        };
>  
>        secrets.secret = mkOption {
> -        type = types.str;
> +        type = types.path;

One thing I don't like is how this breaks everybody's config with a mediocre error message (type mismatch). Alternatives are:
- Introduce `{secret,db,...}File` options for path based passwords. I don't like this because it introduces more options.
- Introduce a type `types.changed types.str types.path` for such situations, maybe even `types.changed "<reason, and remedy>" types.str types.path`. I quite like this one.

I don't consider this a blocker for this PR though.
