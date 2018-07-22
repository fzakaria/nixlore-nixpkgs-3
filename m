From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capstone: 3.0.4 -> 3.0.5
Date: Sun, 22 Jul 2018 03:24:27 +0000
Message-ID: <43948.c406838232@nixpkgs.nixlore.dev>
In-Reply-To: <43948@nixpkgs.nixlore.dev>
References: <43948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43948#issuecomment-406838232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43948&attempt_id=da0f54e2-fd2f-42f4-bc5a-58978635e132)

The following builds were skipped because they don't evaluate on x86_64-darwin: capstone

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
