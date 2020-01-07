From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdm: refactor to properly handle wayland sessions
Date: Tue, 07 Jan 2020 11:30:26 +0000
Message-ID: <76985.rc363706671@nixpkgs.nixlore.dev>
In-Reply-To: <76985.patch.d18ac2bca18e@nixpkgs.nixlore.dev>
References: <76985@nixpkgs.nixlore.dev> <76985.patch.d18ac2bca18e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76985#discussion_r363706671
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -52,6 +52,14 @@ in
>          debugging messages in GDM
>        '';
>  
> +      forceGnomeSessions = mkOption {

Missed this when I looked over last time.

I'm not really convinced this option is necessary tbh. We already have an option to enable gnome sessions through the gnome desktop, so this seems a bit superfluous.
