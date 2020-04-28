From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'nixos-config' not found in Nix search path after update to 20.03
Date: Tue, 28 Apr 2020 02:42:32 +0000
Message-ID: <86012.c620343799@nixpkgs.nixlore.dev>
In-Reply-To: <86012@nixpkgs.nixlore.dev>
References: <86012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86012#issuecomment-620343799
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An errant `nix.nixPath = lib.mkDefault (lib.mkBefore [ "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos" ]);` crept into my config and broke everything. No bug, just user error.
