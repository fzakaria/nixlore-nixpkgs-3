From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeApplications.okteta: 0.25.2 -> 0.25.3
Date: Thu, 06 Sep 2018 22:52:57 +0000
Message-ID: <46221.c419267121@nixpkgs.nixlore.dev>
In-Reply-To: <46221@nixpkgs.nixlore.dev>
References: <46221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46221#issuecomment-419267121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46221&attempt_id=d20f69d2-8686-465d-a56e-a31805418cfd)

The following builds were skipped because they don't evaluate on x86_64-darwin: kdeApplications.okteta

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
