From: "ivanovs-4" <ivanovs-4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS inside LXC container on Ubuntu 14.04 as host
Date: Fri, 23 Mar 2018 14:15:47 +0000
Message-ID: <9735.c375678877@nixpkgs.nixlore.dev>
In-Reply-To: <9735@nixpkgs.nixlore.dev>
References: <9735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9735#issuecomment-375678877
X-GitHub-Login: ivanovs-4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @rejsmont. Thank you for your answer.

I checked the network with the container ubuntu. It works right away. The container gets an ipv4 address.
The nixos container gets an ip6 address. But the Internet is not accessible through it. "Could not resolve host name".
I event can't restart dhcp:
```
[root@nixos:~]# systemctl stop dhcpcd
Failed to connect to bus: No such file or directory
```
I guess I need to make a more fully functional image of the system instead of the one that the command creates `nix-build -E '(import <nixpkgs/nixos/release.nix> {}).containerTarball.x86_64-linux'`.
Do not know how.
