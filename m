From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.3.1 -> 3.3.2
Date: Mon, 26 Nov 2018 18:00:53 +0000
Message-ID: <51063.c441736613@nixpkgs.nixlore.dev>
In-Reply-To: <51063@nixpkgs.nixlore.dev>
References: <51063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51063#issuecomment-441736613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51063&attempt_id=842b9c1c-5fba-4359-b1c2-721e99e59f4d)

The following builds were skipped because they don't evaluate on x86_64-darwin: postfix

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
