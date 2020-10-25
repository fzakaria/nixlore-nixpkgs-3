From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Sun, 25 Oct 2020 08:35:01 +0000
Message-ID: <35536.rc511565427@nixpkgs.nixlore.dev>
In-Reply-To: <35536.patch.d63fe23be038@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.patch.d63fe23be038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r511565427
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix b/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
> @@ -11,6 +11,15 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ dovecot openssl ];
>  
> +  patches = [
> +    # Fix mtime comparison so that scripts can be precompiled

Could you link your PR also?
