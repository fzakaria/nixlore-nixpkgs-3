From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Mon, 17 Apr 2017 20:51:14 +0000
Message-ID: <24610.rc111818839@nixpkgs.nixlore.dev>
In-Reply-To: <24610.rc110936732@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev> <24610.rc110936732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r111818839
X-GitHub-Login: Ericson2314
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

https://github.com/NixOS/nixpkgs/pull/24974 other uses :D.
