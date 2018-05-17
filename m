From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsscsi: 0.28 -> 0.29
Date: Thu, 17 May 2018 12:03:50 +0000
Message-ID: <40663.c389842958@nixpkgs.nixlore.dev>
In-Reply-To: <40663@nixpkgs.nixlore.dev>
References: <40663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40663#issuecomment-389842958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40663&attempt_id=7ffae8f8-23ca-4f52-ac12-c0647003408d)

The following builds were skipped because they don't evaluate on x86_64-darwin: lsscsi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
