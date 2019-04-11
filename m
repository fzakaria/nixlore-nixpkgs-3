From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add python as a runtime dependency for tracker search
Date: Thu, 11 Apr 2019 18:42:21 +0000
Message-ID: <59293.rc274579155@nixpkgs.nixlore.dev>
In-Reply-To: <59293.rc274550982@nixpkgs.nixlore.dev>
References: <59293@nixpkgs.nixlore.dev> <59293.rc274550982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59293#discussion_r274579155
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
> @@ -3,9 +3,11 @@
>  , debugSupport ? false # Debugging
>  , guiSupport ? true, dbus ? null # GUI (disable to run headless)
>  , webuiSupport ? true # WebUI
> +, searchSupport ? true, python ? null # Search

I don't see why anyone would want to disable it, but the [INSTALL](https://github.com/qbittorrent/qBittorrent/blob/master/INSTALL) file in qbittorrent says that python is optional so I decided to add an option.
