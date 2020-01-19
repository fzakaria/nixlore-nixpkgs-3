From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 19 Jan 2020 16:25:50 +0000
Message-ID: <77578.rc368305881@nixpkgs.nixlore.dev>
In-Reply-To: <77578.rc365856786@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.rc365856786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r368305881
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -173,6 +189,15 @@ in
>          '';
>        };
>  
> +      acceptTerms = mkOption {

If Let's Encrypt wants users to accept their terms I don't think implicitly accepting it for endusers should be the way to go. This knob is the exact place where we can point users to the terms of services of Lets Encrypt.

This doesn't make much sense though when overriding the API endpoints (`-s|--server`) because then we can't know where the correct ToS are.
