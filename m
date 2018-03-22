From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.10.1 -> 0.11.1
Date: Thu, 22 Mar 2018 14:39:29 +0000
Message-ID: <37624.c375329819@nixpkgs.nixlore.dev>
In-Reply-To: <37624@nixpkgs.nixlore.dev>
References: <37624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37624#issuecomment-375329819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37624&attempt_id=7eb94af9-f303-4087-9b82-94b8a4437c56)

The following builds were skipped because they don't evaluate on x86_64-darwin: bazel

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
