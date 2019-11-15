From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZooKeeper clustering broken on 19.03 due to /etc/hosts change
Date: Fri, 15 Nov 2019 18:31:10 +0000
Message-ID: <57566.c554476216@nixpkgs.nixlore.dev>
In-Reply-To: <57566@nixpkgs.nixlore.dev>
References: <57566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57566#issuecomment-554476216
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this issue using dnsmasq as a DNS server for a LAN. `dnsmasq` will read from `hosts` and then provide `127.0.1.1` as the address of the host. Which will break any lookup of that host on the LAN.
