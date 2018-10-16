From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebank: 5.2.1 -> 5.2.2
Date: Tue, 16 Oct 2018 04:02:22 +0000
Message-ID: <48502.c430093189@nixpkgs.nixlore.dev>
In-Reply-To: <48502@nixpkgs.nixlore.dev>
References: <48502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48502#issuecomment-430093189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48502&attempt_id=13533355-e33b-4f25-8621-b488bbcdc786)

The following builds were skipped because they don't evaluate on x86_64-darwin: homebank

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
