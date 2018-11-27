From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reiserfsprogs: fix cross compilation
Date: Tue, 27 Nov 2018 21:22:25 +0000
Message-ID: <51144.c442221856@nixpkgs.nixlore.dev>
In-Reply-To: <51144@nixpkgs.nixlore.dev>
References: <51144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51144#issuecomment-442221856
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51144&attempt_id=5b3ebdd2-e69b-44cc-b420-94fd2ad8cada)

The following builds were skipped because they don't evaluate on x86_64-darwin: reiserfsprogs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
