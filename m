From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero-gui: only exclude darwin in meta.platforms
Date: Thu, 04 Jul 2019 17:44:44 +0000
Message-ID: <64305.rc300473369@nixpkgs.nixlore.dev>
In-Reply-To: <64305.patch.032b0e6c121c@nixpkgs.nixlore.dev>
References: <64305@nixpkgs.nixlore.dev> <64305.patch.032b0e6c121c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64305#discussion_r300473369
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/monero-gui/default.nix b/pkgs/applications/altcoins/monero-gui/default.nix
> @@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
>      description = "Private, secure, untraceable currency";
>      homepage    = https://getmonero.org/;
>      license     = licenses.bsd3;
> -    platforms   = [ "x86_64-linux" ];
> +    platforms   = filter (p: p != "x86_64-darwin") platforms.all;

you can use meta.badPlatforms to do the same declaratively.
