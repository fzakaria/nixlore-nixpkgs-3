From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc install builds strange dependencies
Date: Tue, 13 Nov 2018 14:39:42 +0000
Message-ID: <50253.c438288950@nixpkgs.nixlore.dev>
In-Reply-To: <50253@nixpkgs.nixlore.dev>
References: <50253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50253#issuecomment-438288950
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because of your config/overlays. `nix-env -f '<nixpkgs>' -iA vlc` probably also works, but evaluating the entirety of nixpkgs ([as nix-env -i without -A does](https://nixos.wiki/wiki/FAQ/nix-env_-iA)) with your overlays and/or packageOverrides seems to require building the entire system. This is presumably because of a use of `system.replaceRuntimeDependencies` within a nixos evaluation taking place in your config.
