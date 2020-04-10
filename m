From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] nixos/network-interfaces: Assert that bridges can get an address via DHCP
Date: Fri, 10 Apr 2020 15:29:30 +0000
Message-ID: <84221.c612079385@nixpkgs.nixlore.dev>
In-Reply-To: <84221@nixpkgs.nixlore.dev>
References: <84221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84221#issuecomment-612079385
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Right, I really need to get my tabs under control… It now looks like this:
```
error: 
Failed assertions:
- There are the bridges [ br0 ] configured while `networking.useDHCP` is enabled.
dhcpcd doesn't give IPv4 addresses to bridges by default anymore,
so you have to set `networking.useDHCP = false` and then whitelist
every interface you need DHCP on with
`networking.interfaces.<name?>.useDHCP = true`.

(use '--show-trace' to show detailed location information)
```
