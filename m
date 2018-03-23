From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiften: 3.0beta2 -> 4.0
Date: Fri, 23 Mar 2018 05:48:15 +0000
Message-ID: <37686.c375552125@nixpkgs.nixlore.dev>
In-Reply-To: <37686@nixpkgs.nixlore.dev>
References: <37686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37686#issuecomment-375552125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37686&attempt_id=92936cef-7e26-448a-b634-777af2bb8b62)

The following builds were skipped because they don't evaluate on x86_64-darwin: swiften

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
