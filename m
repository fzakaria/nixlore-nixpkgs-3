From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lief: init at 0.9.0
Date: Tue, 26 Jun 2018 05:54:29 +0000
Message-ID: <42565.c400187563@nixpkgs.nixlore.dev>
In-Reply-To: <42565@nixpkgs.nixlore.dev>
References: <42565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42565#issuecomment-400187563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42565&attempt_id=ff2d83f0-ef35-458c-a40e-99a5f871edbe)

The following builds were skipped because they don't evaluate on x86_64-darwin: lief

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
