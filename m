From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: fix kernel config options
Date: Tue, 09 Jun 2020 07:55:12 +0000
Message-ID: <88946.rc437208259@nixpkgs.nixlore.dev>
In-Reply-To: <88946.patch.bbe71613b6e6@nixpkgs.nixlore.dev>
References: <88946@nixpkgs.nixlore.dev> <88946.patch.bbe71613b6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88946#discussion_r437208259
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -184,6 +184,7 @@ let
>  
>        # needed for ss
>        INET_DIAG         = yes;
> +      INET_TCP_DIAG     = yes;

Detail that seems unimportant: in current master we have `module` but "you" switched it to `yes`... that's an intentional difference from the following two?
