From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qbittorrent: 4.1.0 -> 4.1.1
Date: Thu, 31 May 2018 01:56:02 +0000
Message-ID: <41252.rc191970940@nixpkgs.nixlore.dev>
In-Reply-To: <41252.patch.09f2d9b888bb@nixpkgs.nixlore.dev>
References: <41252@nixpkgs.nixlore.dev> <41252.patch.09f2d9b888bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41252#discussion_r191970940
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
> @@ -1,44 +1,47 @@
> [...]
>    configureFlags = [
>      "--with-boost-libdir=${boost.out}/lib"
> -    "--with-boost=${boost.dev}"
> -    (if guiSupport then "" else "--disable-gui")
> -    (if webuiSupport then "" else "--disable-webui")
> -  ] ++ optional debugSupport "--enable-debug";
> +    "--with-boost=${boost.dev}" ]
> +    ++ optional (!guiSupport) "--disable-gui --enable-systemd" # Also place qbittorrent-nox systemd service files

`optionals` here would be a bit cleaner, see https://github.com/NixOS/nixpkgs/blob/18.03/pkgs/applications/networking/mailreaders/claws-mail/default.nix#L72-L76
