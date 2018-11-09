From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.12.2 -> 1.12.3
Date: Fri, 09 Nov 2018 19:37:02 +0000
Message-ID: <50056.c437471515@nixpkgs.nixlore.dev>
In-Reply-To: <50056@nixpkgs.nixlore.dev>
References: <50056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50056#issuecomment-437471515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50056&attempt_id=3b3926b2-0c14-4983-a01d-cb2eebe36f65)

The following builds were skipped because they don't evaluate on x86_64-darwin: libinput

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
