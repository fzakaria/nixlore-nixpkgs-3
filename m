From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mailman: postorius & hyperkitty support
Date: Wed, 11 Sep 2019 07:32:17 +0000
Message-ID: <67951.rc323096318@nixpkgs.nixlore.dev>
In-Reply-To: <67951.rc322914158@nixpkgs.nixlore.dev>
References: <67951@nixpkgs.nixlore.dev> <67951.rc322914158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67951#discussion_r323096318
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -715,6 +715,8 @@ in {
>  
>    mailman = disabledIf (!isPy3k) (callPackage ../servers/mail/mailman/core.nix { });
>  
> +  mailman-web = disabledIf (!isPy3k) (callPackage ../servers/mail/mailman/web.nix { });

I don't know ... I am not convinced that defining that module exclusively for NixOS is an improvement.
