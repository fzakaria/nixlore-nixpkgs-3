From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using OverlayFS for nixos containers
Date: Fri, 16 Dec 2016 20:28:10 +0000
Message-ID: <21183.c267688392@nixpkgs.nixlore.dev>
In-Reply-To: <21183@nixpkgs.nixlore.dev>
References: <21183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21183#issuecomment-267688392
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz yes it makes sense to have both options: copy vs bind mounts - we did something to build rkt images: https://github.com/Mic92/nix2aci. How did you perform the mounts? My idea was to make an shared bind mount of an arbitrary directory (let's called it `/mnt/containerstore`) in the host to container to `/nix/store`, so that mount events are propagated. In this directory every packages, which is used by container, can be bind mounted on the host to `/mnt/containerstore`. This approach has the advantage that containers can be updated without performing a restart. I plan to build something like this for lxc actually.
