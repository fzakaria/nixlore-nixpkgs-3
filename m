From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add nix-prefetch-docker script
Date: Thu, 28 Mar 2019 22:15:16 +0000
Message-ID: <58360.c477791081@nixpkgs.nixlore.dev>
In-Reply-To: <58360@nixpkgs.nixlore.dev>
References: <58360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58360#issuecomment-477791081
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah! Actually I'm working on something quite similar: https://github.com/nmattia/niv/pull/34 ;)

I think we could expose this derivation in `all-packages.nix`. Something such as:
```
nix-prefetch-docker = callPackage build-support/docker/nix-prefectch-docker.nix {}
```

Otherwise I tried it and it's working fine.
