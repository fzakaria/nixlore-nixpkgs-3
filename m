From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Mon, 08 Jul 2019 12:55:20 +0000
Message-ID: <36274.rc301076428@nixpkgs.nixlore.dev>
In-Reply-To: <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r301076428
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -605,35 +659,143 @@ sub multiLineList {
> [...]
> +  # The simplest way to get to the software installed there is by
> +  # running
> +  #
> +  # \$ xhost +si:localuser:network
> +  # \$ sudo -Hiu network firefox &disown
> +  # \$ sudo -Hiu network qtox &disown
> +  #
> +  # from the account logged in into X11.

Honestly this feels like it should be a whole new option,which will add the required wrappers and sudo configurations.
Also for desktop users you should probably point to `programs.firejail`
