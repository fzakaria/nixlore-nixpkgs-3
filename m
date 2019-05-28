From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tridactyl-native: init at 1.14.9
Date: Tue, 28 May 2019 10:03:00 +0000
Message-ID: <61703.rc288024202@nixpkgs.nixlore.dev>
In-Reply-To: <61703.rc287601575@nixpkgs.nixlore.dev>
References: <61703@nixpkgs.nixlore.dev> <61703.rc287601575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61703#discussion_r288024202
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -67,6 +68,7 @@ let
>          ([ ]
>            ++ lib.optional (cfg.enableBrowserpass or false) (lib.getBin browserpass)
>            ++ lib.optional (cfg.enableBukubrow or false) bukubrow
> +          ++ lib.optional (cfg.enableTridactylNative or false) tridactyl-native

If we ever do get support for packaging extensions, I'd guess we'd put it in `browserExtensions.tridactyl` or so anyways, and you could install the native one via `pkgs.tridactyl`. Anyways, if you really think we should leave the -native part in the name then so be it.
