From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.ova build fails on Hydra
Date: Fri, 16 Jun 2017 16:10:05 +0000
Message-ID: <25901.c309067581@nixpkgs.nixlore.dev>
In-Reply-To: <25901@nixpkgs.nixlore.dev>
References: <25901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25901#issuecomment-309067581
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be we're running insstall commands for the ova inside the sandbox, which prevents setuid/gid, _however_, we do use setsid/setgid in some places:

ex in nixos-prepare-root:

    mkdir -m 1775 -p $mountPoint/nix/store
