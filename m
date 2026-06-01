From: "icewind1991" <icewind1991@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables service cannot be restarted due to checkscript
Date: Mon, 01 Jun 2026 17:04:35 +0000
Message-ID: <24318.c4594768862@nixpkgs.nixlore.dev>
In-Reply-To: <24318@nixpkgs.nixlore.dev>
References: <24318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24318#issuecomment-4594768862
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> however, when i tried to get it working, it failed because `nft` wasn't in the `PATH` visible to docker. i looked into trying to override dependencies to add nftables, but based on the way other tools like iptables are made visible to docker, i couldn't find an easy way to do it: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/virtualization/docker/default.nix#L173-L184

You can add extra packages with `virtualisation.docker.extraPackages`.

For anyone else finding this ticket

```nix
virtualisation.docker = {
  extraPackages = with pkgs; [nftables];
  extraOptions = "--firewall-backend=nftables";
}
```

Seems to work to make everything work
