From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard module issue / upgrade 18.09 -> 19.03
Date: Sat, 30 Apr 2022 16:11:41 +0000
Message-ID: <56040.c1114013080@nixpkgs.nixlore.dev>
In-Reply-To: <56040@nixpkgs.nixlore.dev>
References: <56040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56040#issuecomment-1114013080
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same is happening with a PR merging 'vmware-host' module. It is using [kmod's modprobe](https://github.com/NixOS/nixpkgs/blob/764618d46cf8f82cc01fc759b5bab931626f5bb2/nixos/modules/virtualisation/vmware-host.nix#L153) for a certain service, and it is complaining about not finding the modules, as shown [here](https://github.com/NixOS/nixpkgs/pull/169966#issuecomment-1112598319).

It is looking at `/run/booted-system` instead of `/run/current-system`, where the modules are located.
