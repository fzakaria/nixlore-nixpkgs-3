From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use C++ 11 for MySQL 5.7 to fix build in mac
Date: Thu, 28 Feb 2019 21:14:21 +0000
Message-ID: <56384.c468440811@nixpkgs.nixlore.dev>
In-Reply-To: <56384@nixpkgs.nixlore.dev>
References: <56384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56384#issuecomment-468440811
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Any reason why this won't work on mac?

NixOS tests build thin NixOS (Linux) images and run them in qemu, sharing host /nix/store with the guest. AFAIK there is no fundamental reason why this or equivalent can't be supported on macOS, but it is not easy. For one thing, if I'm not mistaken, `nix-build nixos/tests/….nix` does not establish cross compilation from the host OS to Linux if the host OS is not Linux.

> Can I add that to this pr? Should I?

I think this PR was ready as it was. I left it for a while for someone more active to merge it.
