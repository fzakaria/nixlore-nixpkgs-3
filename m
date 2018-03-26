From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmtp: 1.1.14 -> 1.1.15
Date: Mon, 26 Mar 2018 01:03:10 +0000
Message-ID: <37822.c376019106@nixpkgs.nixlore.dev>
In-Reply-To: <37822@nixpkgs.nixlore.dev>
References: <37822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37822#issuecomment-376019106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37822&attempt_id=740e8491-7cd1-40cf-9dd5-9717515630ea)

The following builds were skipped because they don't evaluate on x86_64-darwin: libmtp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
