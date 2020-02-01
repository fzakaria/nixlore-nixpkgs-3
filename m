From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elementary-planner: init at 2.1.1
Date: Sat, 01 Feb 2020 06:55:16 +0000
Message-ID: <78859.rc373762999@nixpkgs.nixlore.dev>
In-Reply-To: <78859.rc372985719@nixpkgs.nixlore.dev>
References: <78859@nixpkgs.nixlore.dev> <78859.rc372985719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78859#discussion_r373762999
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/elementary-planner/default.nix b/pkgs/applications/office/elementary-planner/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  postPatch = ''
> +    chmod +x build-aux/meson/post_install.py
> +    patchShebangs build-aux/meson/post_install.py
> +
> +    # Fix version string not updated in this release.
> +    # (please check if still needed when updating!)
> +    substituteInPlace src/Dialogs/Preferences.vala \
> +      --replace v2.0.8 v${version}

I opened https://github.com/alainm23/planner/pull/194
