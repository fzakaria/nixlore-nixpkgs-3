From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfuse : unstable-2018-02-20 -> 0.1.103
Date: Sat, 04 Aug 2018 21:33:34 +0000
Message-ID: <44450.c410478976@nixpkgs.nixlore.dev>
In-Reply-To: <44450@nixpkgs.nixlore.dev>
References: <44450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44450#issuecomment-410478976
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44450&attempt_id=705684e0-dee3-42b0-8613-894c119dcd7e)

The following builds were skipped because they don't evaluate on x86_64-darwin: squashfuse

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
