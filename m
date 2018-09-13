From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mako: init at 1.1
Date: Thu, 13 Sep 2018 14:04:13 +0000
Message-ID: <46606.c421018957@nixpkgs.nixlore.dev>
In-Reply-To: <46606@nixpkgs.nixlore.dev>
References: <46606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46606#issuecomment-421018957
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46606&attempt_id=a61a0b77-b53c-4cd6-bfb0-af5b21139cda)

The following builds were skipped because they don't evaluate on x86_64-linux: mako

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
