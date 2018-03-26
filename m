From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jfbview: 0.5.4 -> 0.5.5
Date: Mon, 26 Mar 2018 00:32:56 +0000
Message-ID: <37654.c376016704@nixpkgs.nixlore.dev>
In-Reply-To: <37654@nixpkgs.nixlore.dev>
References: <37654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37654#issuecomment-376016704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37654&attempt_id=052fc855-a5bf-415c-9a9f-46938f2efe28)

The following builds were skipped because they don't evaluate on x86_64-darwin: jfbview

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
