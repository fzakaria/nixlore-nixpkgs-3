From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: fix libunwind detection by fixing use of lib.optional
Date: Wed, 23 May 2018 14:40:58 +0000
Message-ID: <40994.c391372552@nixpkgs.nixlore.dev>
In-Reply-To: <40994@nixpkgs.nixlore.dev>
References: <40994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40994#issuecomment-391372552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40994&attempt_id=4143e017-aeb2-4d34-9f54-a29abff9cde5)

The following builds were skipped because they don't evaluate on x86_64-darwin: strace

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
