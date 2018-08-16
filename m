From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirtk: init at 2.0.0
Date: Thu, 16 Aug 2018 09:06:54 +0000
Message-ID: <44993.c413477645@nixpkgs.nixlore.dev>
In-Reply-To: <44993@nixpkgs.nixlore.dev>
References: <44993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44993#issuecomment-413477645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44993&attempt_id=c40c5a0e-e6c5-4a99-8371-4e8562e08099)

The following builds were skipped because they don't evaluate on x86_64-darwin: mirtk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
