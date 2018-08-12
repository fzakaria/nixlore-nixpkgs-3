From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.4.3 -> 1.5.0
Date: Sun, 12 Aug 2018 18:30:30 +0000
Message-ID: <44939.c412362540@nixpkgs.nixlore.dev>
In-Reply-To: <44939@nixpkgs.nixlore.dev>
References: <44939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44939#issuecomment-412362540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44939&attempt_id=3cdc238e-e8fa-43a4-80ee-f5966a62e487)

Attempted: gitea

Partial log (click to expand)
```
runtime.main()
        /root/src/usr/share/go-linux-arm64-bootstrap/src/runtime/proc.go:185 +0x1f4 fp=0x44248cdfd0 sp=0x44248cdf80
runtime.goexit()
        /root/src/usr/share/go-linux-arm64-bootstrap/src/runtime/asm_arm64.s:981 +0x4 fp=0x44248cdfd0 sp=0x44248cdfd0
go tool dist: FAILED: /nix/store/3h4iipk9ybf4wqjqip7ra83zcy0cmcyi-go-bootstrap/share/go/bin/go install -gcflags=-l -tags=math_big_pure_go compiler_bootstrap bootstrap/cmd/...: exit status 2
/nix/store/2kfw97wvm9rlzsnmwh8c522sf9j685yd-stdenv-linux/setup: fork: retry: Resource temporarily unavailable
builder for '/nix/store/gy9dgxx261p8x2g637p06fvv1da0a1ff-go-1.10.3.drv' failed with exit code 2
cannot build derivation '/nix/store/1prm7lbl1ibxyhb947a2iyifs11kn6fw-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zy82hk30qpcbj8z62g12h2wkq3yq81jj-gitea-1.5.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/zy82hk30qpcbj8z62g12h2wkq3yq81jj-gitea-1.5.0.drv' failed
```
