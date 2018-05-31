From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: Fix path to mount and findmnt command
Date: Thu, 31 May 2018 07:09:29 +0000
Message-ID: <41272.c393431384@nixpkgs.nixlore.dev>
In-Reply-To: <41272@nixpkgs.nixlore.dev>
References: <41272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41272#issuecomment-393431384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41272&attempt_id=a9c0a289-9d9a-4906-b6b2-dbd9e6696903)

The following builds were skipped because they don't evaluate on x86_64-darwin: openshift

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
