From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost-desktop: init at 4.1.1
Date: Sat, 26 May 2018 14:21:45 +0000
Message-ID: <40794.c392264618@nixpkgs.nixlore.dev>
In-Reply-To: <40794@nixpkgs.nixlore.dev>
References: <40794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40794#issuecomment-392264618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40794&attempt_id=65770807-2b76-4955-a1f1-afdcb6934d2a)

The following builds were skipped because they don't evaluate on x86_64-darwin: mattermost-desktop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
