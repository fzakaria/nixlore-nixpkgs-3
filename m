From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] journaldriver: 1.0.0 -> 1.1.0
Date: Tue, 09 Oct 2018 21:36:12 +0000
Message-ID: <48106.c428361323@nixpkgs.nixlore.dev>
In-Reply-To: <48106@nixpkgs.nixlore.dev>
References: <48106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48106#issuecomment-428361323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48106&attempt_id=a2a8d021-5069-44ce-be38-a6081b2647e8)

The following builds were skipped because they don't evaluate on x86_64-darwin: journaldriver

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
