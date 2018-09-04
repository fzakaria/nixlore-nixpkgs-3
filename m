From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxnet: 1.1.0 -> 1.2.1
Date: Tue, 04 Sep 2018 09:05:43 +0000
Message-ID: <46026.c418295288@nixpkgs.nixlore.dev>
In-Reply-To: <46026@nixpkgs.nixlore.dev>
References: <46026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46026#issuecomment-418295288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46026&attempt_id=4f8e22b1-ebec-4baa-9890-b640fdde137c)

The following builds were skipped because they don't evaluate on x86_64-darwin: mxnet, python36Packages.mxnet, python27Packages.mxnet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
