From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inboxer: 1.0.3 -> 1.0.4
Date: Sat, 31 Mar 2018 14:29:25 +0000
Message-ID: <38226.c377696879@nixpkgs.nixlore.dev>
In-Reply-To: <38226@nixpkgs.nixlore.dev>
References: <38226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38226#issuecomment-377696879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38226&attempt_id=ad6b2a21-18fb-4d96-bfe6-aeb17cbe290f)

The following builds were skipped because they don't evaluate on x86_64-darwin: inboxer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
