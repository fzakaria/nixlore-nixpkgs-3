From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aesop: fix build with vala_42
Date: Tue, 18 Sep 2018 18:14:34 +0000
Message-ID: <46848.c422494634@nixpkgs.nixlore.dev>
In-Reply-To: <46848@nixpkgs.nixlore.dev>
References: <46848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46848#issuecomment-422494634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46848&attempt_id=c3677f8c-45f7-49ed-9ab2-7f3629b9fa6b)

The following builds were skipped because they don't evaluate on x86_64-darwin: aesop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
