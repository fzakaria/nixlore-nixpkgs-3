From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_rpm-ostree:_2018.5_=E2=86=92_2019.1?=
Date: Fri, 23 Nov 2018 14:25:20 +0000
Message-ID: <50953.c441253565@nixpkgs.nixlore.dev>
In-Reply-To: <50953@nixpkgs.nixlore.dev>
References: <50953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50953#issuecomment-441253565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50953&attempt_id=a4e1dbb8-7908-4860-9e99-956e099c42e0)

The following builds were skipped because they don't evaluate on x86_64-darwin: rpm-ostree

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
