From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qbittorrent: 4.1.0 -> 4.1.1
Date: Thu, 31 May 2018 01:54:03 +0000
Message-ID: <41252.rc191970689@nixpkgs.nixlore.dev>
In-Reply-To: <41252.rc191934028@nixpkgs.nixlore.dev>
References: <41252@nixpkgs.nixlore.dev> <41252.rc191934028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41252#discussion_r191970689
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
> @@ -1,44 +1,47 @@
> [...]
> -  meta = {
> -    description = "Free Software alternative to µtorrent";
> +  meta = with stdenv.lib; {
> +    description = "Featureful free software BitTorrent client";
>      homepage    = https://www.qbittorrent.org/;
>      license     = licenses.gpl2;
> -    platforms   = platforms.linux;
> +    platforms   = with platforms; unix;

The bot has attempted to build qbittorrent on Darwin and it did not succeed: https://github.com/NixOS/nixpkgs/pull/41252#issuecomment-393368796, https://logs.nix.ci/?key=nixos/nixpkgs.41252&attempt_id=ca7f7512-a616-42ca-bb60-f50432dc9303 . Supporting Darwin requires additional work, and it is out of scope of this PR.
