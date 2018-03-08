From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Thu, 08 Mar 2018 23:10:03 +0000
Message-ID: <36274.rc173321752@nixpkgs.nixlore.dev>
In-Reply-To: <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173321752
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -595,36 +638,178 @@ sub multiLineList {
> [...]
> +  # keys. This will have no effect unless `sound.enable` is set.
> +  # You want to leave this disabled if you run a desktop environment
> +  # like KDE, Gnome, Xfce, etc, as those handle such things
> +  # themselves.
> +  # You might want to enable this if you run a minimalistic desktop
> +  # environment or work from bare linux ttys/framebuffers.
> +
> +  # sound.mediaKeys.enable = true;

I think removing this section about mediakeys would make it easier to merge, since mediakeys being an option is a bit contentious.
