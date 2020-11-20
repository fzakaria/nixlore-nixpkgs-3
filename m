From: "jeschmidt" <jeschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nfs4 idmapd fails to operate without additional configuration (clone of #34638 for nfs4)
Date: Fri, 20 Nov 2020 05:37:46 +0000
Message-ID: <68106.c730863062@nixpkgs.nixlore.dev>
In-Reply-To: <68106@nixpkgs.nixlore.dev>
References: <68106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68106#issuecomment-730863062
X-GitHub-Login: jeschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I removed those lines from configuration.nix, did a rebuild, and rebooted the system.  ID mapping is still working properly but I noticed that I still have the symlink from /sbin/request-key to /run/current-system/sw/bin/request-key and also a symlink from /etc/request-key.conf to /etc/static/request-key.conf and I don't know if those are residual from my workaround or if they are present due to the proper fixes in 20.03.  I suspect the only clean test would be a new install of nixos, as I don't want to go randomly deleting those symlinks either.  Maybe I'll spin up a VM to test it, but it looks good so far...
