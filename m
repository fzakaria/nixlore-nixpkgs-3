From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x42-plugins: 20170428 -> 20180320
Date: Mon, 30 Apr 2018 15:59:07 +0000
Message-ID: <39720.c385443780@nixpkgs.nixlore.dev>
In-Reply-To: <39720@nixpkgs.nixlore.dev>
References: <39720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39720#issuecomment-385443780
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39720&attempt_id=b46b82cc-9c5a-46bd-a014-c37480b20088)

The following builds were skipped because they don't evaluate on x86_64-darwin: x42-plugins

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
