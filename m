From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pidgin-discord: init at 0.9.2018.04.10.git.9a97886
Date: Tue, 10 Apr 2018 12:49:57 +0000
Message-ID: <38679.rc180407296@nixpkgs.nixlore.dev>
In-Reply-To: <38679.r110819483@nixpkgs.nixlore.dev>
References: <38679@nixpkgs.nixlore.dev> <38679.r110819483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38679#discussion_r180407296
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-discord/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-discord/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  makeFlags = [
> +    "PLUGIN_DIR_PURPLE=/lib/pidgin/"
> +    "DATA_ROOT_DIR_PURPLE=/share"
> +    "DESTDIR=$(out)"
> +  ];
> +
> +  installPhase = ''
> +    install -Dm755 -t $out/lib/pidgin/ libdiscord.so

Does not the default install phase work? You can overwrite the pkgconfig variables using `PKG_CONFIG_${package}_${variable}` (e.g. `PKG_CONFIG_PURPLE_PLUGINDIR = "lib/pidgin";`)
