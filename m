From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix some USB keyboards not working in initrd shell
Date: Sun, 13 Apr 2014 07:00:31 +0000
Message-ID: <2169.c40301107@nixpkgs.nixlore.dev>
In-Reply-To: <2169@nixpkgs.nixlore.dev>
References: <2169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2169#issuecomment-40301107
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, it seems that commits in question are around torvalds/linux@c1117afb85890adf4073c7ff18ebcb4d0495e6af which was between 3.10 and 3.11 and there are quite a few reports of this issue.

@falsifian could you please run `nixos-generate-config --show-hardware-config` and see if it includes this module in `boot.initrd.availableKernelModules`?
