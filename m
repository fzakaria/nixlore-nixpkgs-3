From: "KiyoNetcat" <KiyoNetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables service cannot be restarted due to checkscript
Date: Sun, 05 Apr 2026 21:10:46 +0000
Message-ID: <24318.c4189534971@nixpkgs.nixlore.dev>
In-Reply-To: <24318@nixpkgs.nixlore.dev>
References: <24318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24318#issuecomment-4189534971
X-GitHub-Login: KiyoNetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi docker appears to have experimental nftables support built-in as of 29.0.0: https://docs.docker.com/engine/network/firewall-nftables/

however, when i tried to get it working, it failed because `nft` wasn't in the `PATH` visible to docker. i looked into trying to override dependencies to add nftables, but based on the way other tools like iptables are made visible to docker, i couldn't find an easy way to do it: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/virtualization/docker/default.nix#L173-L184
