From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-hangouts: 2017-10-08 -> 2018-03-28
Date: Thu, 12 Apr 2018 10:10:38 +0000
Message-ID: <38819.c380750484@nixpkgs.nixlore.dev>
In-Reply-To: <38819@nixpkgs.nixlore.dev>
References: <38819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38819#issuecomment-380750484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38819&attempt_id=374b326d-9566-4569-8694-2fcf9aa7b2be)

The following builds were skipped because they don't evaluate on x86_64-darwin: purple-hangouts

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
