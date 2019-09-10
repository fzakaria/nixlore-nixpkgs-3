From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mailman: postorius & hyperkitty support
Date: Tue, 10 Sep 2019 19:09:12 +0000
Message-ID: <67951.rc322914158@nixpkgs.nixlore.dev>
In-Reply-To: <67951.patch.72c7ba5aba1d@nixpkgs.nixlore.dev>
References: <67951@nixpkgs.nixlore.dev> <67951.patch.72c7ba5aba1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67951#discussion_r322914158
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -715,6 +715,8 @@ in {
>  
>    mailman = disabledIf (!isPy3k) (callPackage ../servers/mail/mailman/core.nix { });
>  
> +  mailman-web = disabledIf (!isPy3k) (callPackage ../servers/mail/mailman/web.nix { });

This is not the right place. `python-packages.nix` should only contain libraries. This is configuration for the mailman module and should be situated there (it is) and be called from there (which it is not currently).
