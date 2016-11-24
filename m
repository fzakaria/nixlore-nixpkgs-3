From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update to docker 1.13.x
Date: Thu, 24 Nov 2016 07:13:21 +0000
Message-ID: <20656.c262705914@nixpkgs.nixlore.dev>
In-Reply-To: <20656@nixpkgs.nixlore.dev>
References: <20656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20656#issuecomment-262705914
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But we have separated packages for `runc` and `containerd`, why did you put them all into docker nix expression? You can update `runc` and `containerd`, and use closest stable release, the same as docker team should do. Even if exact "versions" are needed, the runc and containerd packages can be overrided and overrides can be put in `all-package.nix`, or if that looks kinda ugly, they can be also put into docker expression, but i would really like to reuse packages as much as possible. Also spearate package should be made for `libnetwork` and for `tiny`
