From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: 3.2.1 -> 3.2.2
Date: Tue, 23 Oct 2018 18:10:15 +0000
Message-ID: <48904.c432358523@nixpkgs.nixlore.dev>
In-Reply-To: <48904@nixpkgs.nixlore.dev>
References: <48904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48904#issuecomment-432358523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48904&attempt_id=b925f6eb-60c1-4e4a-82da-fc486bad88bb)

The following builds were skipped because they don't evaluate on x86_64-darwin: shairport-sync

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
