From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thttpd: 2.28 -> 2.29
Date: Tue, 29 May 2018 23:51:28 +0000
Message-ID: <41233.c392984881@nixpkgs.nixlore.dev>
In-Reply-To: <41233@nixpkgs.nixlore.dev>
References: <41233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41233#issuecomment-392984881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41233&attempt_id=f355a8b7-c92e-4508-864a-3f17c3f9f990)

The following builds were skipped because they don't evaluate on x86_64-darwin: thttpd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
