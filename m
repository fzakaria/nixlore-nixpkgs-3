From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.27.0 -> 1.27.1
Date: Sun, 13 Aug 2017 08:51:43 +0000
Message-ID: <27746.c322030009@nixpkgs.nixlore.dev>
In-Reply-To: <27746@nixpkgs.nixlore.dev>
References: <27746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27746#issuecomment-322030009
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus: the update to 1.27.0 (50831d543d) broke our linux bootstrap tools, and this bump didn't fix them.  Now it's blocking the `nixpkgs-unstable` channel, so I think we should revert to 1.26.x if we don't find another solution within days.  *I personally don't expect to put much more of my time into this.*

Test command: `nix-build pkgs/top-level/release.nix -A stdenvBootstrapTools.x86_64-linux`
