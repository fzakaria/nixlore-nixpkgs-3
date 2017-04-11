From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Tue, 11 Apr 2017 15:37:35 +0000
Message-ID: <24610.rc110936732@nixpkgs.nixlore.dev>
In-Reply-To: <24610@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r110936732
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -108,6 +108,9 @@ rec {
>    # Flip the order of the arguments of a binary function.
>    flip = f: a: b: f b a;
>  
> +  # Apply function if argument is non-null
> +  mapNullable = f: a: if isNull a then a else f a;

Functions used in only one place shouldn't be added to `lib`.
