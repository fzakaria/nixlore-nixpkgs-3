From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broken darwin packages (d)
Date: Thu, 20 Sep 2018 20:39:10 +0000
Message-ID: <47051.c423325207@nixpkgs.nixlore.dev>
In-Reply-To: <47051@nixpkgs.nixlore.dev>
References: <47051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47051#issuecomment-423325207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47051&attempt_id=b619de75-e1ac-440b-b8fd-515857e908ea)

The following builds were skipped because they don't evaluate on x86_64-darwin: dico, docker-proxy, dolphinEmuMaster

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
