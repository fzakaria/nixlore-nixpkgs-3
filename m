From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 1.8.0 -> 1.8.1
Date: Fri, 26 Oct 2018 09:41:58 +0000
Message-ID: <49144.c433350982@nixpkgs.nixlore.dev>
In-Reply-To: <49144@nixpkgs.nixlore.dev>
References: <49144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49144#issuecomment-433350982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49144&attempt_id=6538cf9c-5124-49a9-b3d7-add1c2eea024)

The following builds were skipped because they don't evaluate on x86_64-darwin: rspamd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
