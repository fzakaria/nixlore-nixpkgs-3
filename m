From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: 4.0.1 -> 4.0.2
Date: Tue, 16 Oct 2018 05:06:58 +0000
Message-ID: <48511.c430102343@nixpkgs.nixlore.dev>
In-Reply-To: <48511@nixpkgs.nixlore.dev>
References: <48511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48511#issuecomment-430102343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48511&attempt_id=ff97b7c3-7ce6-46f7-9207-e8e61963f240)

The following builds were skipped because they don't evaluate on x86_64-darwin: gmsh

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
