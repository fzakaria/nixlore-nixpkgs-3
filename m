From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 3.0.0 -> 3.0.1
Date: Thu, 20 Sep 2018 22:56:41 +0000
Message-ID: <47020.c423360469@nixpkgs.nixlore.dev>
In-Reply-To: <47020@nixpkgs.nixlore.dev>
References: <47020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47020#issuecomment-423360469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47020&attempt_id=c6cc0214-66d2-4a4f-9e71-36c8265ae57e)

The following builds were skipped because they don't evaluate on x86_64-darwin: collectd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
