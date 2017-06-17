From: "titanous" <titanous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPlugins: fix path for shared object links
Date: Sat, 17 Jun 2017 20:00:32 +0000
Message-ID: <26653.rc122575835@nixpkgs.nixlore.dev>
In-Reply-To: <26653.rc122564856@nixpkgs.nixlore.dev>
References: <26653@nixpkgs.nixlore.dev> <26653.rc122564856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26653#discussion_r122575835
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/commons.nix b/pkgs/applications/video/kodi/commons.nix
> @@ -77,7 +77,7 @@ rec {
>      # them. Symlinking .so, as setting LD_LIBRARY_PATH is of no use
>      installPhase = let n = namespace; in ''
>        make install
> -      ln -s $out/lib/addons/${n}/${n}.so.${version} $out/${pluginDir}/${n}.so
> +      ln -s $out/lib/addons/${n}/${n}.so.${version} $out/${pluginDir}/${n}/${n}.so.${version}

I don't think so, Kodi looks for this exact path for each plugin.
