From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vbam: unstable-2017-09-04 -> 2.1.0
Date: Tue, 16 Oct 2018 14:40:59 +0000
Message-ID: <48566.c430264238@nixpkgs.nixlore.dev>
In-Reply-To: <48566@nixpkgs.nixlore.dev>
References: <48566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48566#issuecomment-430264238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48566&attempt_id=4412d9d9-cc6c-4db0-b328-9cb7cbe860f6)

The following builds were skipped because they don't evaluate on x86_64-darwin: vbam

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
