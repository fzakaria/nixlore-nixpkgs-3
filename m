From: "Martchus" <Martchus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Thu, 22 Aug 2019 14:40:17 +0000
Message-ID: <65480.rc316716310@nixpkgs.nixlore.dev>
In-Reply-To: <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r316716310
X-GitHub-Login: Martchus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake qttools ];
> +
> +  cmakeFlags = lib.optionals (!enablePlasmoidSupport) ["-DNO_PLASMOID=ON"]
> +    ++ lib.optionals (!enableKioPluginSupport) ["-DNO_FILE_ITEM_ACTION_PLUGIN=ON"]
> +    ++ lib.optionals systemdSupport ["-DSYSTEMD_SUPPORT=ON"]
> +    # See https://github.com/Martchus/syncthingtray/issues/42
> +    ++ lib.optionals enablePlasmoidSupport ["-DQT_PLUGIN_DIR:STRING=${placeholder "out"}/lib/qt-5"]

I have no experience with your build system so just ignore this if I'm wrong - but to me it looks like `-DQT_PLUGIN_DIR...` would only be added if one enables the Plasmoid support. However, the KIO plugin is also a plugin and most likely needs this as well. I'd just add `-DQT_PLUGIN_DIR...` unconditionally. Setting this variable will not cause any problems if no plugins are built after all. And if I add more plugins in the future you're also covered.
