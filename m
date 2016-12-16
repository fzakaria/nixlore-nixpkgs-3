From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using OverlayFS for nixos containers
Date: Fri, 16 Dec 2016 16:05:04 +0000
Message-ID: <21183.c267627674@nixpkgs.nixlore.dev>
In-Reply-To: <21183@nixpkgs.nixlore.dev>
References: <21183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21183#issuecomment-267627674
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've some changes in my stash which bind-mount only the needed store paths into a container. I didn't push it yet because imperative containers are broken with this code and supporting both would require some refactoring.

It's remarkable though that I didn't notice big differences in performance while (unscientifically) running the container tests on my laptop. We also should check how many mounts are possible, both per namespace and globally in the kernel.

To protect the nix store of the host we only have two solutions: Either via bind mounts or by copying the system closure into a new nix store. Currently, nixos-containers even use the nix-daemon of the host which while being handy is a major security risk because it's running as root.

Does it make sense to support both approaches? For imperative containers, we would need support for copying the system closure anyway if we want to separate the store of the host and the container.
