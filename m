From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-optimise doesn't run in a container of *any* host
Date: Tue, 25 Jun 2019 12:47:45 +0000
Message-ID: <63578.c505428988@nixpkgs.nixlore.dev>
In-Reply-To: <63578@nixpkgs.nixlore.dev>
References: <63578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63578#issuecomment-505428988
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it shouldn't be an option. What matters here is whether the container has its own Nix store. It should be possible to detect this automatically (e.g. by looking at whether `/nix/var/nix/daemon-socket` is a read-only bind mount) and make `nix-optimise` conditional on that.

Or just add `systemd.services.nix-optimise.enable = false` to `modules/virtualisation/container-config.nix` (since that's the module for containers that share the host's Nix store).
