From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 01:44:32 +0000
Message-ID: <48637.rc248514843@nixpkgs.nixlore.dev>
In-Reply-To: <48637.r193390471@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.r193390471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248514843
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/apps/switchboard-plugs/security-privacy/default.nix b/pkgs/desktops/elementary/apps/switchboard-plugs/security-privacy/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    patchShebangs meson/post_install.py
> +
> +    substituteInPlace src/Views/LockPanel.vala --subst-var-by LIGHTLOCKER_GSETTINGS_PATH ${lightlocker}/share/gsettings-schemas/${lightlocker.name}/glib-2.0/schemas
> +    substituteInPlace src/Views/FirewallPanel.vala --subst-var-by SWITCHBOARD_SEC_PRIV_GSETTINGS_PATH $out/share/gsettings-schemas/${pname}-${version}/glib-2.0/schemas
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Switchboard Security & Privacy Plug ";

Stray trailing space.
