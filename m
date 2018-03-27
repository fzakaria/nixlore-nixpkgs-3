From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: kmsxx: build with gcc6
Date: Tue, 27 Mar 2018 21:33:53 +0000
Message-ID: <37939.c376683216@nixpkgs.nixlore.dev>
In-Reply-To: <37939@nixpkgs.nixlore.dev>
References: <37939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37939#issuecomment-376683216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37939&attempt_id=9c81caa1-c446-4419-8683-c78da81ca8c4)

The following builds were skipped because they don't evaluate on x86_64-darwin: kmsxx

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
