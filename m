From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texmaker: 5.0.2 -> 5.0.3
Date: Thu, 08 Nov 2018 18:10:03 +0000
Message-ID: <49926.c437100216@nixpkgs.nixlore.dev>
In-Reply-To: <49926@nixpkgs.nixlore.dev>
References: <49926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49926#issuecomment-437100216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49926&attempt_id=cc72208c-ed49-4482-8042-a95b2f2d16af)

The following builds were skipped because they don't evaluate on x86_64-darwin: texmaker

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
