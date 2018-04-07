From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meson: fix rpath fixup
Date: Sat, 07 Apr 2018 07:07:19 +0000
Message-ID: <35513.c379440058@nixpkgs.nixlore.dev>
In-Reply-To: <35513@nixpkgs.nixlore.dev>
References: <35513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35513#issuecomment-379440058
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is the cyclic dependency this would introduce:
`systemd -> cryptsetup -> devicemapper -> systemd`. Not sure how to resolve it.

It comes from [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/lvm2/default.nix#L35).
