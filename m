From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.screengrab: 1.97 -> 1.98
Date: Wed, 23 May 2018 02:44:01 +0000
Message-ID: <40953.c391202772@nixpkgs.nixlore.dev>
In-Reply-To: <40953@nixpkgs.nixlore.dev>
References: <40953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40953#issuecomment-391202772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40953&attempt_id=f4d4cae5-d03f-4ff2-99a0-84394e429438)

The following builds were skipped because they don't evaluate on x86_64-darwin: lxqt.screengrab

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
