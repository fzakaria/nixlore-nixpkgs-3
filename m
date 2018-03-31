From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 3.0.5 -> 3.1.0
Date: Sat, 31 Mar 2018 22:27:57 +0000
Message-ID: <37887.c377727901@nixpkgs.nixlore.dev>
In-Reply-To: <37887@nixpkgs.nixlore.dev>
References: <37887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37887#issuecomment-377727901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37887&attempt_id=cf884852-7a22-4088-af90-dd7be49c3ca5)

The following builds were skipped because they don't evaluate on x86_64-linux: slack

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
