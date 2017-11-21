From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Tue, 21 Nov 2017 12:37:11 +0000
Message-ID: <30882.rc152262148@nixpkgs.nixlore.dev>
In-Reply-To: <30882.patch.0f7f606ffeb7@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev> <30882.patch.0f7f606ffeb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r152262148
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ti-rpc/default.nix b/pkgs/development/libraries/ti-rpc/default.nix
> @@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
>      sed -es"|/etc/netconfig|$out/etc/netconfig|g" -i doc/Makefile.in tirpc/netconfig.h
>    '';
>  
> +  configureFlags = ''

I am slightly worried making this unconditional, because a future maintainer might notice that it builds fine on non-cross and remove it, thus breaking the cross case.
