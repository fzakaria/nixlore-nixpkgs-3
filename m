From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agedu: init at 20180522.5b12791
Date: Tue, 26 Jun 2018 16:39:49 +0000
Message-ID: <42538.c400382330@nixpkgs.nixlore.dev>
In-Reply-To: <42538@nixpkgs.nixlore.dev>
References: <42538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42538#issuecomment-400382330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42538&attempt_id=16e52c24-c3a6-43a9-bc3f-716a6dc05a00)

The following builds were skipped because they don't evaluate on x86_64-darwin: agedu

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
