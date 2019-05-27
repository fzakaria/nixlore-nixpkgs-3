From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tridactyl-native: init at 1.14.9
Date: Mon, 27 May 2019 13:20:27 +0000
Message-ID: <61703.rc287788527@nixpkgs.nixlore.dev>
In-Reply-To: <61703.rc287601575@nixpkgs.nixlore.dev>
References: <61703@nixpkgs.nixlore.dev> <61703.rc287601575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61703#discussion_r287788527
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

Hmm, but then it's still the tridactyl package from the same repo, and we'd probably just make it have multiple outputs, one for the native part, one for the extension part.
