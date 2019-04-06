From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davmail: set logging default to warn, instead of debug
Date: Sat, 06 Apr 2019 01:22:02 +0000
Message-ID: <58778.rc272778290@nixpkgs.nixlore.dev>
In-Reply-To: <58778.rc271273587@nixpkgs.nixlore.dev>
References: <58778@nixpkgs.nixlore.dev> <58778.rc271273587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58778#discussion_r272778290
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/davmail.nix b/nixos/modules/services/mail/davmail.nix
> @@ -58,18 +58,26 @@ in
> [...]
> -        url = cfg.url;
> -        caldavPort = 1080;
> -        imapPort = 1143;
> -        ldapPort = 1389;
> -        popPort = 1110;
> -        smtpPort = 1025;
> +      services.davmail.config = mapAttrs (name: mkDefault) {
> +        davmail = {

@Infinisil good to go?
