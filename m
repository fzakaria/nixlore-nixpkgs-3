From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webtorrent_desktop: init at 0.19.0
Date: Tue, 27 Feb 2018 11:10:16 +0000
Message-ID: <35840.rc170888228@nixpkgs.nixlore.dev>
In-Reply-To: <35840.patch.e66511ddd684@nixpkgs.nixlore.dev>
References: <35840@nixpkgs.nixlore.dev> <35840.patch.e66511ddd684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35840#discussion_r170888228
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/webtorrent_desktop/default.nix b/pkgs/applications/video/webtorrent_desktop/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +      substituteInPlace $out/share/applications/webtorrent-desktop.desktop \
> +        --replace /opt/webtorrent-desktop/WebTorrent $out/bin/WebTorrent
> +    '';
> +
> +    meta = with stdenv.lib; {
> +      description = "Streaming torrent app for Mac, Windows, and Linux.";
> +      homepage = https://webtorrent.io/desktop;
> +      licenses = licenses.mit;

`license =` instead of `licenses =`
