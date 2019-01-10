From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add fake hashes
Date: Thu, 10 Jan 2019 15:09:37 +0000
Message-ID: <53754.rc246795409@nixpkgs.nixlore.dev>
In-Reply-To: <53754@nixpkgs.nixlore.dev>
References: <53754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53754#discussion_r246795409
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -294,4 +294,9 @@ rec {
>    */
>    isFunction = f: builtins.isFunction f ||
>      (f ? __functor && isFunction (f.__functor f));
> +
> +  # Fake hashes. Can be used as hash placeholders, when computing hash ahead isn't trivial
> +  fakeMd5 = "00000000000000000000000000000000";

Let's delete the md5 option. People shouldn't use it anymore.
