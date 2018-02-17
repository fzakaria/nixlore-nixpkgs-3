From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.taskwhisperer: init at v11
Date: Sat, 17 Feb 2018 08:04:09 +0000
Message-ID: <35066.rc168915936@nixpkgs.nixlore.dev>
In-Reply-To: <35066.patch.05d9196f7b23@nixpkgs.nixlore.dev>
References: <35066@nixpkgs.nixlore.dev> <35066.patch.05d9196f7b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35066#discussion_r168915936
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/taskwhisperer/default.nix b/pkgs/desktops/gnome-3/extensions/taskwhisperer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +    mkdir -p $out/share/gnome-shell/extensions/${uuid}
> +    cp *.js $out/share/gnome-shell/extensions/${uuid}
> +    cp -r extra $out/share/gnome-shell/extensions/${uuid}
> +    cp -r icons $out/share/gnome-shell/extensions/${uuid}
> +    cp -r locale $out/share/gnome-shell/extensions/${uuid}
> +    cp -r schemas $out/share/gnome-shell/extensions/${uuid}
> +    cp -r translation $out/share/gnome-shell/extensions/${uuid}

This probably is not needed for installation (https://extensions.gnome.org/extension-data/taskwhisperer-extension%40infinicode.de.v10.shell-extension.zip). Ugh, they should just provide a makefile.
