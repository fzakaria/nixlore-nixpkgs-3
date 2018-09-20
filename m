From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kgraphviewer: 2.4.2 -> 2.4.3
Date: Thu, 20 Sep 2018 18:53:14 +0000
Message-ID: <47031.c423293944@nixpkgs.nixlore.dev>
In-Reply-To: <47031@nixpkgs.nixlore.dev>
References: <47031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47031#issuecomment-423293944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47031&attempt_id=45463ce0-d75b-4345-b892-b2ac58fd0c33)

The following builds were skipped because they don't evaluate on x86_64-darwin: kgraphviewer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
