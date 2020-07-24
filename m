From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Fri, 24 Jul 2020 18:39:22 +0000
Message-ID: <81172.c663677995@nixpkgs.nixlore.dev>
In-Reply-To: <81172@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#issuecomment-663677995
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,
thank you for this pull request. I tried to test it together with my local docker setup, putting this into ``/etc/nixos/configuration.nix``:
```
[...]
  nixpkgs.config = {
    packageOverrides = pkgs: {
      # FIXME: Use iptables-nftables-compat
      pr81172 = import (fetchTarball 
        "${nixpkgs-tars}0b4e135d8e9c76a43346ae24e33572e627951203.tar.gz") 
          { config = config.nixpkgs.config; };
      };
    };
  };
[...]
  environment = {
    systemPackages = with pkgs; [
    [...]
    pr81172.nftables
    pr81172.iptables-nftables-compat
    pr81172.docker
    pr81172.docker-compose
[...]
```
But somehow it doesn't seem to work:
```
docker-compose -f wordpress.yml up
[...]
db_1         | 2020-07-24T18:32:10.084323Z 0 [Note] mysqld: ready for connections.
db_1         | Version: '5.7.29'  socket: '/var/run/mysqld/mysqld.sock'  port: 3306  MySQL Community Server (GPL)
wordpress_1  | [24-Jul-2020 18:33:09 UTC] PHP Warning:  mysqli::__construct(): (HY000/2002): Connection timed out in Standard input code on line 22
wordpress_1  | 
wordpress_1  | MySQL Connection Error: (2002) Connection timed out
```
The nft ruleset remains unchanged:
```
nft list ruleset
[...]
table ip nat {
	chain prerouting {
		type nat hook prerouting priority dstnat; policy accept;
	}

	chain postrouting {
		type nat hook postrouting priority srcnat; policy accept;
	}
}
table ip filter {
	chain DOCKER-USER {
		meta mark set 0x00000001
	}
}
```
I put following lines into my nftables configuration:
```
[...]
chain forward {
  type filter hook forward priority security; policy drop;
  mark 1 accept
[...]
table ip filter {
  chain DOCKER-USER {
    mark set 1
  }
}
```
This setup worked for me on ArchLinux using iptables-nftables-compat :(

Best regards
Jonas
