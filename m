From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Fixes for various bugs introduced by stdenv update in staging
Date: Thu, 20 Jul 2017 20:35:18 +0000
Message-ID: <27522.rc128624091@nixpkgs.nixlore.dev>
In-Reply-To: <27522.patch.baad4134161e@nixpkgs.nixlore.dev>
References: <27522@nixpkgs.nixlore.dev> <27522.patch.baad4134161e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27522#discussion_r128624091
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ppp/default.nix b/pkgs/tools/networking/ppp/default.nix
> @@ -34,7 +34,9 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postFixup = ''
> -    substituteInPlace $out/bin/{pon,poff,plog} --replace "/usr/sbin" "$out/bin"
> +    for tgt in pon poff plog; do
> +      substituteInPlace "$out/bin/$tgt" --replace "/usr/sbin" "$out/bin"

Do you know what the underlying error is here (I'll find it if you don't off-hand)? I didn't intend to change the interface of substituteInPlace so I should fix that rather than this package need be changed.
