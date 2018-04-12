From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-discord: init at 2018-04-10
Date: Thu, 12 Apr 2018 09:30:09 +0000
Message-ID: <38686.rc181019546@nixpkgs.nixlore.dev>
In-Reply-To: <38686.r111544482@nixpkgs.nixlore.dev>
References: <38686@nixpkgs.nixlore.dev> <38686.r111544482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38686#discussion_r181019546
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-discord/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-discord/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ pidgin json_glib ];
> +
> +  makeFlags = [
> +    "DESTDIR=$(out)"
> +  ];
> +
> +  PKG_CONFIG_PURPLE_PLUGINDIR = "/lib/pidgin";

This should probably be `lib/purple-2`, see https://github.com/NixOS/nixpkgs/pull/38311.
