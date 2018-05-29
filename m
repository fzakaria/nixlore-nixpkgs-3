From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-linuxbrowser: init at 0.3.1
Date: Tue, 29 May 2018 02:15:54 +0000
Message-ID: <41190.rc191291364@nixpkgs.nixlore.dev>
In-Reply-To: <41190.patch.347f73aeb214@nixpkgs.nixlore.dev>
References: <41190@nixpkgs.nixlore.dev> <41190.patch.347f73aeb214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41190#discussion_r191291364
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/linuxbrowser.nix b/pkgs/applications/video/obs-studio/linuxbrowser.nix
> @@ -0,0 +1,48 @@
> +# We don't have a wrapper which can supply obs-studio plugins so you have to
> +# somewhat manually install this:
> +
> +# nix-env -f . -iA obs-linuxbrowser
> +# mkdir -p ~/.config/obs-studio/plugins
> +# ln -s ~/.nix-profile/share/obs/obs-plugins/obs-linuxbrowser ~/.config/obs-studio/plugins/

It would be great if we could write an obs-studio-with-plugins derivation. I had a quick go but it doesn't look straight forward to get obs-studio to look into a specific plugins path. I also can't figure out where the plugin paths are specified in the obs-studio code.
