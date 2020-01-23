From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: add missing kubelet dependency for container systemd services
Date: Thu, 23 Jan 2020 14:03:52 +0000
Message-ID: <78313.c577694702@nixpkgs.nixlore.dev>
In-Reply-To: <78313@nixpkgs.nixlore.dev>
References: <78313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78313#issuecomment-577694702
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good points. I was not aware that loading docker images is so trivial that it can be done in a one liner and has nothing to do with kubelet at all.

Since `docker-containers.nix` creates an individual systemd service for each container and we might want to load multiple images in one go, i would not do the preloading inside these services but in a separated  `docker-images-preloader.service` and make the other services depend on that one.

So after this we would have:
 -  `options.docker-containers` to autorun containers 
 - `options.docker-images` to preload docker images.

With having this, we could also remove `services.kubernetes.kubelet.seedDockerImages` and instead make the kubelet service depend on the new `docker-images-preloader service`. It does the exact same thing anyways and the options would be unnecessarily redundant

What do you think?
