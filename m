From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Wed, 18 Sep 2019 14:27:31 +0000
Message-ID: <68035.c532710033@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-532710033
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do we even do this in the first place? The `/bin` directory is [more likely](https://github.com/NixOS/nixpkgs/blob/eb59755f70b5f3d675de509178ebc57346d6601b/nixos/modules/config/system-path.nix#L111-L112) to be linked to the profile (and thus `PATH`) [than `/share/applications`](https://github.com/NixOS/nixpkgs/blob/eb59755f70b5f3d675de509178ebc57346d6601b/nixos/modules/config/xdg/menus.nix#L17-L18) (to `XDG_DATA_DIRS`). I can understand this for [XDG Autostart](https://github.com/NixOS/nixpkgs/blob/eb59755f70b5f3d675de509178ebc57346d6601b/nixos/modules/config/xdg/autostart.nix#L17-L19) desktop files, which might `Exec` things in `libexec` but for app launchers, I do not see the point. In fact, it may be even [harmful](https://github.com/NixOS/nixpkgs/issues/68737#issuecomment-531501954) for some launchers.
