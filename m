From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roccat-tools: init at 5.7.0
Date: Mon, 10 Sep 2018 19:54:03 +0000
Message-ID: <45959.c420038967@nixpkgs.nixlore.dev>
In-Reply-To: <45959@nixpkgs.nixlore.dev>
References: <45959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45959#issuecomment-420038967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45959&attempt_id=6006770f-b3a8-4ebe-bf18-ca84d6648e12)

The following builds were skipped because they don't evaluate on x86_64-darwin: roccat-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
