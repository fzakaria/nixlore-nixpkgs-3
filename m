From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qbittorrent: 4.1.0 -> 4.1.1
Date: Wed, 30 May 2018 21:49:02 +0000
Message-ID: <41252.rc191934028@nixpkgs.nixlore.dev>
In-Reply-To: <41252.patch.09f2d9b888bb@nixpkgs.nixlore.dev>
References: <41252@nixpkgs.nixlore.dev> <41252.patch.09f2d9b888bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41252#discussion_r191934028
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

We should not extend the list of supported platforms without testing that they are actually supported, otherwise we will likely just burden macOS Hydra builders with an always broken build. I have asked GrahamcOfBorg to build this for Mac too; if it does not report success and no one else confirms that this builds on Darwin, the platforms should be restricted back to Linux.
