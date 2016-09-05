From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: deprecate ip-up.target
Date: Mon, 05 Sep 2016 13:49:33 +0000
Message-ID: <18319.c244751413@nixpkgs.nixlore.dev>
In-Reply-To: <18319@nixpkgs.nixlore.dev>
References: <18319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18319#issuecomment-244751413
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://reviewable.io/lgtm.png

---

Reviewed 14 of 14 files at r1.
Review status: all files reviewed at latest revision, 2 unresolved discussions.

---

_[nixos/modules/services/network-filesystems/drbd.nix, line 58 [r1]](https://reviewable.io:443/reviews/nixos/nixpkgs/18319#-KQuaZu4Bt6tHsnc2WG5:-KQuaZu4Bt6tHsnc2WG6:b-bhtydy) ([raw file](https://github.com/nixos/nixpkgs/blob/c03fbd54a2f894a8d466338a3ea015e20256701e/nixos/modules/services/network-filesystems/drbd.nix#L58)):_

> ``` Nix
>       after = [ "systemd-udev.settle.service" "network.target" ];
>       wants = [ "systemd-udev.settle.service" ];
>       wantedBy = [ "multi-user.target" ];
> ```
Verified upstream: https://apt-browse.org/browse/ubuntu/trusty/main/i386/drbd8-utils/2:8.4.4-1ubuntu1/file/lib/systemd/system/drbd.service

---

_[nixos/modules/virtualisation/azure-agent.nix, line 182 [r1]](https://reviewable.io:443/reviews/nixos/nixpkgs/18319#-KQuaKmUyvNkkEPx_0Ss:-KQuaKmUyvNkkEPx_0St:batzxon) ([raw file](https://github.com/nixos/nixpkgs/blob/c03fbd54a2f894a8d466338a3ea015e20256701e/nixos/modules/virtualisation/azure-agent.nix#L182)):_

> ``` Nix
>       wantedBy = [ "multi-user.target" ];
>       after = [ "network-online.target" "sshd.service" ];
>       wants = [ "network-online.target" ];
> ```
I was suspicious this needed to be up sooner, but verified otherwise: https://github.com/Azure/WALinuxAgent/blob/master/init/coreos/cloud-config.yml

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/18319#-:-KQub55jcepjWJ_hOIOa:bnfp4nl)_
