From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zookeeper: 3.4.11 -> 3.4.12
Date: Mon, 30 Apr 2018 13:39:30 +0000
Message-ID: <39715.c385400728@nixpkgs.nixlore.dev>
In-Reply-To: <39715@nixpkgs.nixlore.dev>
References: <39715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39715#issuecomment-385400728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39715&attempt_id=81836107-c14c-4fe7-9fd0-7efcf474d54f)

The following builds were skipped because they don't evaluate on aarch64-linux: zookeeper

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
