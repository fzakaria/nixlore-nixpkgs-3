From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-udev-settle.service is overused
Date: Wed, 15 Sep 2021 08:02:34 +0000
Message-ID: <73095.c919792129@nixpkgs.nixlore.dev>
In-Reply-To: <73095@nixpkgs.nixlore.dev>
References: <73095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73095#issuecomment-919792129
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally GDM appears to be working without udev-settle.
We're now left with only three modules
1. `lock-kernel-modules.nix`: probably the only service where udev-settle might be somewhat appropriate.
2. `zfs.nix`: this is up to upstream to fix ([openzfs/zfs#100891](https://github.com/openzfs/zfs/issues/10891))
3. `openvswitch.nix`: @edude03, can you take a look, please?
