From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.25.0 -> 1.25.1
Date: Sat, 21 Jul 2018 09:27:13 +0000
Message-ID: <43830.c406783512@nixpkgs.nixlore.dev>
In-Reply-To: <43830@nixpkgs.nixlore.dev>
References: <43830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43830#issuecomment-406783512
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43830&attempt_id=eefa8313-efb1-4b55-917b-0b24b9c4028b)

The following builds were skipped because they don't evaluate on aarch64-linux: vscode

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
