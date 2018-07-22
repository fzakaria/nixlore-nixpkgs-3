From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpid: 2.0.29 -> 2.0.30
Date: Sun, 22 Jul 2018 03:37:19 +0000
Message-ID: <43949.c406838662@nixpkgs.nixlore.dev>
In-Reply-To: <43949@nixpkgs.nixlore.dev>
References: <43949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43949#issuecomment-406838662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43949&attempt_id=3dc49419-9e6a-4e33-ae1f-5bcb815db35e)

The following builds were skipped because they don't evaluate on x86_64-darwin: acpid

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
