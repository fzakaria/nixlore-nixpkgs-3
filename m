From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: <nixpkgs-overlays> unusable in NixOS but still causes errors
Date: Tue, 23 Jun 2026 18:09:40 +0000
Message-ID: <24907.c4782112241@nixpkgs.nixlore.dev>
In-Reply-To: <24907@nixpkgs.nixlore.dev>
References: <24907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24907#issuecomment-4782112241
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS system path no longer consults <nixpkgs-overlays>: nixos/modules/misc/nixpkgs.nix imports nixpkgs with overlays = config.nixpkgs.overlays passed explicitly, which bypasses the impure default (overlays ? import ./impure-overlays.nix in pkgs/top-level/impure.nix). So a broken overlay in that path can no longer break nixos-rebuild, and nixpkgs.overlays is the documented single source of truth for system config. The impure discovery still applies to nix-env/nix-shell/import <nixpkgs> {} by design. Closing as resolved.
