From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lc0: init at 0.18.0-rc1
Date: Tue, 30 Oct 2018 16:38:51 +0000
Message-ID: <47392.c434376508@nixpkgs.nixlore.dev>
In-Reply-To: <47392@nixpkgs.nixlore.dev>
References: <47392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47392#issuecomment-434376508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47392&attempt_id=3e2cb2c2-7f68-467c-8010-ff6af5a02a29)

The following builds were skipped because they don't evaluate on aarch64-linux: lc0

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
