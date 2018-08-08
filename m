From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-viewer: 6.0 -> 7.0
Date: Wed, 08 Aug 2018 04:41:04 +0000
Message-ID: <44666.c411282958@nixpkgs.nixlore.dev>
In-Reply-To: <44666@nixpkgs.nixlore.dev>
References: <44666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44666#issuecomment-411282958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44666&attempt_id=c683eed9-5b97-4d9c-9a34-7ba61a8ac401)

The following builds were skipped because they don't evaluate on x86_64-darwin: virt-viewer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
