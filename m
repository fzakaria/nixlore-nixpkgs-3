From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gosmore: fix build with gcc7
Date: Tue, 27 Mar 2018 21:30:35 +0000
Message-ID: <37938.c376682255@nixpkgs.nixlore.dev>
In-Reply-To: <37938@nixpkgs.nixlore.dev>
References: <37938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37938#issuecomment-376682255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37938&attempt_id=6f000301-2488-426a-b87b-b5fd8d5b5457)

The following builds were skipped because they don't evaluate on x86_64-darwin: gosmore

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
