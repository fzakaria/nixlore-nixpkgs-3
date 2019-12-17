From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Tue, 17 Dec 2019 09:13:04 +0000
Message-ID: <53843.c566452499@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-566452499
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry `services.xserver.desktopManager.xterm.enable` was *not* set to false (explicitly). The `defaultText` [here](https://github.com/NixOS/nixpkgs/blob/8dc5ff7dcfd1c58c32004ffae25e6d31ed83d86c/nixos/modules/services/x11/desktop-managers/xterm.nix#L18) is misleading. When `stateVersion` is older then "19.09" it defaults to `xSessionEnabled`, not false..
EDIT: The issue with the code is that the manual gets generated on the hydra builders, not locally, so the `stateVersion` used is the one from the builder. This yields an incorrect `defaultText`.
