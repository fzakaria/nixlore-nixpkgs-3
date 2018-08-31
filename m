From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notify-osd-customizable: init at 0.9.35+16.04.20160415
Date: Fri, 31 Aug 2018 06:19:44 +0000
Message-ID: <43226.c417563902@nixpkgs.nixlore.dev>
In-Reply-To: <43226@nixpkgs.nixlore.dev>
References: <43226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43226#issuecomment-417563902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43226&attempt_id=4d7b514a-a2a1-4ccd-ac81-43dfd0fdaa51)

The following builds were skipped because they don't evaluate on x86_64-darwin: notify-osd-customizable

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
