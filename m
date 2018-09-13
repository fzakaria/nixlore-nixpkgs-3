From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mako: init at 1.1
Date: Thu, 13 Sep 2018 14:04:03 +0000
Message-ID: <46606.c421018891@nixpkgs.nixlore.dev>
In-Reply-To: <46606@nixpkgs.nixlore.dev>
References: <46606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46606#issuecomment-421018891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46606&attempt_id=5ddd0f72-2968-4e04-8df2-b4b27b3bc0d9)

The following builds were skipped because they don't evaluate on aarch64-linux: mako

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
