From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsjtx: 1.8.0 -> 1.9.0
Date: Tue, 29 May 2018 23:32:21 +0000
Message-ID: <41230.c392981186@nixpkgs.nixlore.dev>
In-Reply-To: <41230@nixpkgs.nixlore.dev>
References: <41230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41230#issuecomment-392981186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41230&attempt_id=e9795ffc-a12a-40ed-af40-1bff80f34cb4)

The following builds were skipped because they don't evaluate on x86_64-darwin: wsjtx

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
