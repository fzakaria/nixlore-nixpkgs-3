From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme-sh: 2.7.8 -> 2.7.9
Date: Sun, 22 Jul 2018 04:03:27 +0000
Message-ID: <43951.c406839470@nixpkgs.nixlore.dev>
In-Reply-To: <43951@nixpkgs.nixlore.dev>
References: <43951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43951#issuecomment-406839470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43951&attempt_id=d8f65ba9-eef7-4a9d-850f-78aac63ba61a)

The following builds were skipped because they don't evaluate on x86_64-darwin: acme-sh

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
