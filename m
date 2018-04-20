From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peek: 1.3.0 -> 1.3.1
Date: Fri, 20 Apr 2018 08:41:36 +0000
Message-ID: <39205.c383027935@nixpkgs.nixlore.dev>
In-Reply-To: <39205@nixpkgs.nixlore.dev>
References: <39205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39205#issuecomment-383027935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39205&attempt_id=45ff592c-1bc9-4de5-b73a-362c58c7ce1d)

The following builds were skipped because they don't evaluate on x86_64-darwin: peek

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
