From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: add version with gc64 enabled
Date: Mon, 20 Jan 2020 12:01:32 +0000
Message-ID: <77800.c576244270@nixpkgs.nixlore.dev>
In-Reply-To: <77800@nixpkgs.nixlore.dev>
References: <77800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77800#issuecomment-576244270
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At my [job](https://knot-resolver.cz) we've done some _brief_ testing of 2.1 beta3 on aarch64 (which only supports LJ_GC64 mode IIRC) and it seemed fine*.  I believe it's sufficient to have the builds on Hydra, and they do build already ([example](https://hydra.nixos.org/job/nixpkgs/trunk/luajitPackages.cqueues.aarch64-linux)).  Still, I'm sad to hear that reliability isn't good.  _Luckily, to me aarch64 isn't_ that _important, at least for now._

\* Except for the well-known trouble with light userdata rejecting some pointers, but we worked around that somehow.
