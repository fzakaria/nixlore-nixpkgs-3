From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantailor-advanced: 1.0.12 -> 1.0.14
Date: Tue, 10 Apr 2018 18:53:19 +0000
Message-ID: <38697.c380209318@nixpkgs.nixlore.dev>
In-Reply-To: <38697@nixpkgs.nixlore.dev>
References: <38697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38697#issuecomment-380209318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38697&attempt_id=561967d8-197e-475d-8574-0de6acf9574d)

The following builds were skipped because they don't evaluate on x86_64-darwin: scantailor-advanced

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
