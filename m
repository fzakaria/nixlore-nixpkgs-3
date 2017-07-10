From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: complete remake of postfix service
Date: Mon, 10 Jul 2017 09:10:27 +0000
Message-ID: <27276.rc126369612@nixpkgs.nixlore.dev>
In-Reply-To: <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
References: <27276@nixpkgs.nixlore.dev> <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27276#discussion_r126369612
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -25,149 +26,275 @@ let
> [...]
> 
> -      smtp_tls_CAfile = ${cfg.sslCACert}
> -      smtp_tls_cert_file = ${cfg.sslCert}
> -      smtp_tls_key_file = ${cfg.sslKey}
> +      privileged = mkOption {
> +        type = types.bool;
> +        example = true;
> +        description = "";

Missing description, although I do have an idea what this likely is, even I cannot know for sure and I certainly cannot reimplement the exact same thing without looking at your implementation (which goes against modularity).
