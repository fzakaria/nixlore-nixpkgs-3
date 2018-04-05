From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.28.2 -> 1.28.3
Date: Thu, 05 Apr 2018 17:27:08 +0000
Message-ID: <38480.c379013885@nixpkgs.nixlore.dev>
In-Reply-To: <38480@nixpkgs.nixlore.dev>
References: <38480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38480#issuecomment-379013885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38480&attempt_id=ada3c3b7-9261-48f6-9cfe-fbcc365707d5)

The following builds were skipped because they don't evaluate on x86_64-darwin: busybox

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
