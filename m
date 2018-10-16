From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: 0.100.1 -> 0.100.2
Date: Tue, 16 Oct 2018 07:49:07 +0000
Message-ID: <48541.c430136493@nixpkgs.nixlore.dev>
In-Reply-To: <48541@nixpkgs.nixlore.dev>
References: <48541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48541#issuecomment-430136493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48541&attempt_id=cdf14b08-3a63-4057-af65-1bf8dc430595)

The following builds were skipped because they don't evaluate on x86_64-darwin: clamav

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
