From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ephemeral: init at 4.2.0
Date: Wed, 13 Mar 2019 21:38:40 +0000
Message-ID: <57246.rc265342309@nixpkgs.nixlore.dev>
In-Reply-To: <57246.patch.9af6e96775c4@nixpkgs.nixlore.dev>
References: <57246@nixpkgs.nixlore.dev> <57246.patch.9af6e96775c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57246#discussion_r265342309
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ephemeral/default.nix b/pkgs/applications/networking/browsers/ephemeral/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  buildInputs = [
> +    glib
> +    gtk3
> +    hicolor-icon-theme
> +    libgee
> +    pantheon.granite
> +    python3

I'm pretty sure we only need this in `nativeBuildInputs` so `patchShebangs` can give right python executable path in the `post_install.py`.
