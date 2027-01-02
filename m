From: "ravi-arnan" <ravi-arnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: let the kubectl package win $out/bin/kubectl
Date: Sat, 02 Jan 2027 13:24:40 +0000
Message-ID: <555289.c8307851793@nixpkgs.nixlore.dev>
In-Reply-To: <555289@nixpkgs.nixlore.dev>
References: <555289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555289#issuecomment-8307851793
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair point on Nix isolation. One small detail on the origin: the symlink isn't purely a nixpkgs quirk. Upstream minikube's own handbook documents `ln -s $(which minikube) /usr/local/bin/kubectl` as an alternative to `minikube kubectl --`, alongside the `argv[0]` check in `main.go`, which is why the package creates it.

Whether nixpkgs should still install that symlink by default or drop it is a reasonable call for the package maintainers. Lowering `meta.priority` just looked like the smallest non-breaking fix with zero rebuilds in the meantime; if a maintainer prefers removing the symlink instead, I can switch this PR to that.
