From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coursera-dl: init at 0.10.0
Date: Sun, 22 Apr 2018 22:27:58 +0000
Message-ID: <39338.c383417389@nixpkgs.nixlore.dev>
In-Reply-To: <39338@nixpkgs.nixlore.dev>
References: <39338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39338#issuecomment-383417389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39338&attempt_id=46136881-1686-4977-ae98-064c376ee603)

The following builds were skipped because they don't evaluate on aarch64-linux: coursera-dl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
