From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: 3.5.2 -> 3.5.3
Date: Mon, 21 May 2018 04:31:57 +0000
Message-ID: <40869.c390550484@nixpkgs.nixlore.dev>
In-Reply-To: <40869@nixpkgs.nixlore.dev>
References: <40869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40869#issuecomment-390550484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40869&attempt_id=0e8cbaff-cfea-46e5-af63-a3c07775596e)

The following builds were skipped because they don't evaluate on aarch64-linux: maven

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
