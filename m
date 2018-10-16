From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baresip: 0.5.10 -> 0.5.11
Date: Tue, 16 Oct 2018 07:56:22 +0000
Message-ID: <48542.c430138669@nixpkgs.nixlore.dev>
In-Reply-To: <48542@nixpkgs.nixlore.dev>
References: <48542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48542#issuecomment-430138669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48542&attempt_id=a0c9d8b8-ea76-49ba-8be8-d7f6f10c9324)

The following builds were skipped because they don't evaluate on x86_64-darwin: baresip

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
