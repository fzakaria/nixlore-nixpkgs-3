From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: replace more ip commands
Date: Mon, 20 Aug 2018 14:53:00 +0000
Message-ID: <45383.c414344515@nixpkgs.nixlore.dev>
In-Reply-To: <45383@nixpkgs.nixlore.dev>
References: <45383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45383#issuecomment-414344515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45383&attempt_id=3b5424d7-cfee-48a7-8d3f-223f553af996)

The following builds were skipped because they don't evaluate on x86_64-darwin: zerotierone

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
