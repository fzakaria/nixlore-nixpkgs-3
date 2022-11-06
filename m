From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager-wait-online.service is broken
Date: Sun, 06 Nov 2022 19:01:15 +0000
Message-ID: <59603.c1304869994@nixpkgs.nixlore.dev>
In-Reply-To: <59603@nixpkgs.nixlore.dev>
References: <59603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59603#issuecomment-1304869994
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`networking.networkmanager.enable = true` is what [_enables_ collaterally](https://github.com/NixOS/nixpkgs/blob/68c387c29857e1a3d04b493a15e51f32465424a4/nixos/modules/services/networking/networkmanager.nix#L403) `NetworkManager-wait-online.service`. So what might have looked like causality appears to be just correlation.

`systemd.services.NetworkManager-wait-online.enable = false` would disable waiting for a network available during boot. Besides that waiting should probably [have a timeout](https://github.com/NixOS/nixpkgs/pull/199885)...
