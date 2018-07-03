From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.24.0 -> 1.24.1
Date: Tue, 03 Jul 2018 11:25:13 +0000
Message-ID: <42907.c402119009@nixpkgs.nixlore.dev>
In-Reply-To: <42907@nixpkgs.nixlore.dev>
References: <42907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42907#issuecomment-402119009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42907&attempt_id=17f83080-446d-4905-ba49-b69cc75a1c52)

The following builds were skipped because they don't evaluate on x86_64-linux: vscode

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
