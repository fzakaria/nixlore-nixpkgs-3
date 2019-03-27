From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/colord: don't run as root
Date: Wed, 27 Mar 2019 20:57:00 +0000
Message-ID: <58458.rc269766451@nixpkgs.nixlore.dev>
In-Reply-To: <58458.rc269754583@nixpkgs.nixlore.dev>
References: <58458@nixpkgs.nixlore.dev> <58458.rc269754583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58458#discussion_r269766451
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -339,6 +339,7 @@
>        rss2email = 312;
>        cockroachdb = 313;
>        zoneminder = 314;
> +      colord = 315;

So you're looking for me to use `DynamicUser`?

I thought to do that but upstream provides a `tmpfiles.d` configuration and using that makes it unnecessary.
