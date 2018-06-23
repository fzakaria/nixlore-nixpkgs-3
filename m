From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.1.0 -> 2.1.1
Date: Sat, 23 Jun 2018 16:32:49 +0000
Message-ID: <42437.c399691182@nixpkgs.nixlore.dev>
In-Reply-To: <42437@nixpkgs.nixlore.dev>
References: <42437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42437#issuecomment-399691182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42437&attempt_id=014b866d-d2af-4fc1-803c-dbe49b7d2a0b)

The following builds were skipped because they don't evaluate on x86_64-darwin: urh

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
