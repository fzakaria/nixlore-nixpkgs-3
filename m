From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: add hostname to /etc/hosts by default
Date: Tue, 19 Jun 2018 08:48:31 +0000
Message-ID: <36261.c398323958@nixpkgs.nixlore.dev>
In-Reply-To: <36261@nixpkgs.nixlore.dev>
References: <36261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36261#issuecomment-398323958
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij See https://github.com/NixOS/nixpkgs/blob/release-18.03/nixos/modules/tasks/network-interfaces.nix#L374-L375

```
        The name of the machine.  Leave it empty if you want to obtain
        it from a DHCP server (if using DHCP).
```
So technically someone may have used `hostName = "";` to enabled DHCP based hostname. Personally, I don't do this.
