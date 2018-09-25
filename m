From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AgdaStdlib: 0.16 -> 0.16.1
Date: Tue, 25 Sep 2018 15:40:45 +0000
Message-ID: <47339.c424394834@nixpkgs.nixlore.dev>
In-Reply-To: <47339@nixpkgs.nixlore.dev>
References: <47339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47339#issuecomment-424394834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47339&attempt_id=3c679800-c41e-4232-8620-b8f43036921c)

The following builds were skipped because they don't evaluate on x86_64-darwin: AgdaStdlib

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
