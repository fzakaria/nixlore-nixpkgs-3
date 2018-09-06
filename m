From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: 1.2.31.3 -> 1.2.31.4
Date: Thu, 06 Sep 2018 19:55:56 +0000
Message-ID: <46195.c419221076@nixpkgs.nixlore.dev>
In-Reply-To: <46195@nixpkgs.nixlore.dev>
References: <46195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46195#issuecomment-419221076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46195&attempt_id=4b91cf54-f598-4410-b873-8a49f8ab160a)

The following builds were skipped because they don't evaluate on x86_64-darwin: remmina

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
