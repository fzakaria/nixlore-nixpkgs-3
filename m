From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.22.1 -> 1.22.2
Date: Fri, 13 Apr 2018 05:02:12 +0000
Message-ID: <38879.c381024461@nixpkgs.nixlore.dev>
In-Reply-To: <38879@nixpkgs.nixlore.dev>
References: <38879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38879#issuecomment-381024461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38879&attempt_id=9f177eb3-8fc2-4e4b-b70b-dc6018144837)

The following builds were skipped because they don't evaluate on x86_64-darwin: vscode

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
