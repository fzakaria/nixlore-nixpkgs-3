From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uplifting #37717 pr to release-18.03 branch
Date: Tue, 27 Mar 2018 17:44:10 +0000
Message-ID: <37924.c376613314@nixpkgs.nixlore.dev>
In-Reply-To: <37924@nixpkgs.nixlore.dev>
References: <37924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37924#issuecomment-376613314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37924&attempt_id=c603ea2a-2856-47fd-8c38-9123aaa0bb86)

The following builds were skipped because they don't evaluate on x86_64-darwin: qpid-cpp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
