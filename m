From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for gnupg agent module
Date: Wed, 28 Jun 2017 12:27:44 +0000
Message-ID: <26888.c311644789@nixpkgs.nixlore.dev>
In-Reply-To: <26888@nixpkgs.nixlore.dev>
References: <26888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26888#issuecomment-311644789
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `systemd.packages = [ pkgs.gnupg ];` place the sockets and services as systemd user-services and user-sockets as well (this is apparently because gnupg services are user-specific and not whole-system)? I'm not entirely sure how `systemd.packages = [ pkgs.gnupg ];` is interacting with the `systemd.user` nix code. This is because my configuration had only the `systemd.user` config and not the that specific line. Also if the upstream systemd units supplied by gnupg package works, why bother specifying any `systemd.user` config at all, then they should not be needed.

Also there's a bit of a balance between reifying configuration as nix code, or leaving config as upstream. In some places of nixos, we've been moving configuration to use the nix language, this makes it somewhat more flexible when working in a nix configuration since overrides are possible. In other cases, porting the configuration takes too long and we have just left them as raw text that gets substituted into the relevant locations. I'm not sure whether it's better to have the systemd config for gnupg reified as nix config, or left as just systemd unit files.
