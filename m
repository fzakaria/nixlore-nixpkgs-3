From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qbittorrent: 4.1.0 -> 4.1.1
Date: Wed, 30 May 2018 21:58:36 +0000
Message-ID: <41252.rc191936342@nixpkgs.nixlore.dev>
In-Reply-To: <41252.rc191934028@nixpkgs.nixlore.dev>
References: <41252@nixpkgs.nixlore.dev> <41252.rc191934028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41252#discussion_r191936342
X-GitHub-Login: Anton-Latukha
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

That is why I do it so.
I also do not have Darwin. So ask bot to build.

Probably should look to run macOS on QEMU for testing.
