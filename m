From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexus: fix setup and nixos test
Date: Tue, 15 May 2018 12:01:11 +0000
Message-ID: <40522.c389141643@nixpkgs.nixlore.dev>
In-Reply-To: <40522@nixpkgs.nixlore.dev>
References: <40522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40522#issuecomment-389141643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40522&attempt_id=0fb531df-b314-49f3-a8c1-03b28da43579)

The following builds were skipped because they don't evaluate on aarch64-linux: nexus

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
