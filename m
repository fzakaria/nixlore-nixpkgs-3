From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: introduce meta.supported
Date: Sat, 07 Apr 2018 15:44:32 +0000
Message-ID: <38544.rc179919988@nixpkgs.nixlore.dev>
In-Reply-To: <38544.patch.a4b0411cb7af@nixpkgs.nixlore.dev>
References: <38544@nixpkgs.nixlore.dev> <38544.patch.a4b0411cb7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38544#discussion_r179919988
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -87,5 +87,5 @@ rec {
>          else { parsed = elem; };
>      in lib.matchAttrs pattern platform;
>  
> -  enableIfAvailable = p: if p.meta.available or true then [ p ] else [];
> +  enableIfSupported = p: lib.optional p.meta.supported or true p;

I'm not sure if parens are literally required here but `lib.optional (p.meta.supported or true) p` seems much better IMO.
