From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 09 Mar 2018 15:36:59 +0000
Message-ID: <36274.rc173483291@nixpkgs.nixlore.dev>
In-Reply-To: <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173483291
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -563,6 +563,12 @@ sub multiLineList {
> [...]
>      ];
>  
> +  # This value determines the NixOS release with which your system is to be
> +  # compatible, in order to avoid breaking some software such as database
> +  # servers. You should change this only after NixOS release notes say you
> +  # should.
> +  system.stateVersion = "${\(qw(@release@))}"; # Did you read the comment?
> +

:-1: it shouldn't be near the top if they shouldn't touch it.
