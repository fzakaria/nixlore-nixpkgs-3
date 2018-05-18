From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdeApplications.konquest: init at 2.4
Date: Fri, 18 May 2018 13:06:29 +0000
Message-ID: <40721.c390200912@nixpkgs.nixlore.dev>
In-Reply-To: <40721@nixpkgs.nixlore.dev>
References: <40721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40721#issuecomment-390200912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40721&attempt_id=85dacecd-ae12-42a9-b17b-cf4a50489078)

The following builds were skipped because they don't evaluate on x86_64-darwin: kdeApplications.konquest

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
