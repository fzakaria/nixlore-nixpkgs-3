From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmrig: 2.5.3 -> 2.6.1
Date: Tue, 08 May 2018 08:13:30 +0000
Message-ID: <40056.c387322080@nixpkgs.nixlore.dev>
In-Reply-To: <40056@nixpkgs.nixlore.dev>
References: <40056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40056#issuecomment-387322080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40056&attempt_id=5b792646-8679-4731-80bc-d9da65de7c52)

The following builds were skipped because they don't evaluate on aarch64-linux: xmrig

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
