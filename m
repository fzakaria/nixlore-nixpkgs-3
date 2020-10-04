From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Sun, 04 Oct 2020 12:05:01 +0000
Message-ID: <84324.rc499239182@nixpkgs.nixlore.dev>
In-Reply-To: <84324.r501616956@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.r501616956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r499239182
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -346,6 +346,7 @@ in
>        zoneminder = 314;
>        paperless = 315;
>        #mailman = 316;  # removed 2019-08-30
> +      icecc = 317;

You shouldn't assign static id for a user unless needed. Use of `isSystemUser` is preferred.
