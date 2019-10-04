From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 04 Oct 2019 08:56:23 +0000
Message-ID: <36274.rc331403188@nixpkgs.nixlore.dev>
In-Reply-To: <36274.rc173549366@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.rc173549366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r331403188
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -595,41 +655,172 @@ sub multiLineList {
> [...]
> +  #   packages = pkgs; [ firefox thunderbird qtox ];
> +  #
> +  #   # You probably want it to play sound via ALSA
> +  #   extraGroups = [ "audio" ];
> +  #   # but you probably don't want to give it direct DRI access
> +  #   # since OpenGL video drivers are pretty buggy and giving DRI
> +  #   # access to WebGL might not be the best of ideas.
> +  #   #          ++ [ "video" ];

@oxij in that case the loginctl/udev rules would definitely need adjusting. Only logging in on the console should give you these permissions.
