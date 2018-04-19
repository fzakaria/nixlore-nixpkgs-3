From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-panel searches wrong directories for plugins
Date: Thu, 19 Apr 2018 20:15:07 +0000
Message-ID: <39068.c382866622@nixpkgs.nixlore.dev>
In-Reply-To: <39068@nixpkgs.nixlore.dev>
References: <39068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39068#issuecomment-382866622
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you enable the xfce module? For path to be installed to a profile (e.g. `/run/current-system/sw`) it needs to be listed in `environment.pathsToLink`, which the xfce module does:

https://github.com/NixOS/nixpkgs/blob/eb0943feb08078e94b34e377af094fcf3a036330/nixos/modules/services/x11/desktop-managers/xfce.nix#L107
