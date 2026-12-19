From: "tuxiqae" <tuxiqae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich: Changing `mediaLocation` later causes `Error: ENOENT: no such file or directory, open '...'`
Date: Sat, 19 Dec 2026 16:53:01 +0000
Message-ID: <490345.c7870935187@nixpkgs.nixlore.dev>
In-Reply-To: <490345@nixpkgs.nixlore.dev>
References: <490345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490345#issuecomment-7870935187
X-GitHub-Login: tuxiqae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without checking the Immich code or what actually happened, I can assume that it's because the NixOS implementation also [grants Immich access to the directory](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-apps/immich.nix#L501-L514) using the `systemd.tmpfiles` setting.

I assume that amending the path via the UI just sets the env var [`IMMICH_MEDIA_LOCATION` or `UPLOAD_LOCATION`](https://docs.immich.app/install/environment-variables/) which tells Immich where to look, but doesn't grant it the necessary FS permissions.
Fixing it might only be possible on Immich's side (disable this setting for immutable setups), but I'm not sure whether they usually comply with that sort of asks.
