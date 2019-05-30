From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/malloc: apply allocator settings to systemd units
Date: Thu, 30 May 2019 21:10:51 +0000
Message-ID: <62238.c497487544@nixpkgs.nixlore.dev>
In-Reply-To: <62238@nixpkgs.nixlore.dev>
References: <62238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62238#issuecomment-497487544
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This variant is no better?
```
  environment.etc."ld-nix.so.preload".text = ''
    ${pkgs.jemalloc}/lib/libjemalloc.so
  '';
```
Example. With ld-nix.so.preload:
```
sudo lsof -p `pgrep vsftpd` | grep malloc                                                                                                                                                                 
vsftpd  17274 root  mem    REG     0,26   625688 1293183 /nix/store/dzwh7cvw7d3x3mizzyypa741saxpjp4s-malloc-provider-jemalloc/lib/libjemalloc.so
```
With environment.variables.LD_PRELOAD and systemd.extraConfig library not loaded.
