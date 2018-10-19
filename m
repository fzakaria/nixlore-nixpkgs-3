From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Fri, 19 Oct 2018 01:23:38 +0000
Message-ID: <48637.rc226511221@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc226484284@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc226484284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226511221
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/switchboard-plugs/security-privacy/default.nix b/pkgs/desktops/elementary/switchboard-plugs/security-privacy/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    ./hardcode-lightlocker-gsettings.patch
> +  ];
> +
> +  postPatch = ''
> +    chmod +x meson/post_install.py
> +    patchShebangs meson/post_install.py
> +
> +    substituteInPlace src/Views/LockPanel.vala --subst-var-by LIGHTLOCKER_GSETTINGS_PATH ${lightlocker}/share/gsettings-schemas/${lightlocker.name}/glib-2.0/schemas

Might as well use `substituteInPlace` for both of them since I can't use a placeholder and `substituteAll` for the other one.
