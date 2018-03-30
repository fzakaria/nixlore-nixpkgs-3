From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umockdev: 0.11.1 -> 0.11.2
Date: Fri, 30 Mar 2018 18:34:39 +0000
Message-ID: <38128.c377591801@nixpkgs.nixlore.dev>
In-Reply-To: <38128@nixpkgs.nixlore.dev>
References: <38128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38128#issuecomment-377591801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38128&attempt_id=aa2c51df-5b6c-4a54-b469-0d2cfde0a1ed)

The following builds were skipped because they don't evaluate on x86_64-darwin: fwupd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
