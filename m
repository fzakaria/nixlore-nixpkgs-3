From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lightdm: enable the accounts daemon to find dbus interface
Date: Thu, 16 Aug 2018 11:54:45 +0000
Message-ID: <45107.rc210567275@nixpkgs.nixlore.dev>
In-Reply-To: <45107.patch.7fbdd7fcf424@nixpkgs.nixlore.dev>
References: <45107@nixpkgs.nixlore.dev> <45107.patch.7fbdd7fcf424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45107#discussion_r210567275
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
> @@ -212,6 +212,10 @@ in
>      # lightdm uses the accounts daemon to rember language/window-manager per user
>      services.accounts-daemon.enable = true;
>  
> +    # Enable the accounts daemon to find lightdm's dbus interface
> +    environment.pathsToLink = [ "/share/accountsservice" ];

I think this should go to `accountsservice.nix`. There might be other extensions than lightdm.
