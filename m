From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 09 Mar 2018 21:34:02 +0000
Message-ID: <36274.rc173573911@nixpkgs.nixlore.dev>
In-Reply-To: <36274.rc173549366@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.rc173549366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173573911
X-GitHub-Login: oxij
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

> should automatically have access to sound and video devices via loginctl / udev rules

So you have a machine with a bunch of ssh accounts shared by a whole organization. Everyone should have access to sound and video devices by default? What about the "input" group that allows you to emulate key presses on evdev devices? I absolutely disagree.
