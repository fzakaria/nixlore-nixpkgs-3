From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin.dde-api: init at 3.1.30
Date: Fri, 12 Oct 2018 11:13:20 +0000
Message-ID: <48262.c429291316@nixpkgs.nixlore.dev>
In-Reply-To: <48262@nixpkgs.nixlore.dev>
References: <48262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48262#issuecomment-429291316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48262&attempt_id=b6785a0f-0c6a-44aa-a8b5-fa93f3f0b686)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.go-gir-generator, deepin.dde-api

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
