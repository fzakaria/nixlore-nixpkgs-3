From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.0.0 -> 3.4.1.0
Date: Fri, 11 May 2018 18:06:56 +0000
Message-ID: <40339.c388441638@nixpkgs.nixlore.dev>
In-Reply-To: <40339@nixpkgs.nixlore.dev>
References: <40339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40339#issuecomment-388441638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40339&attempt_id=cad8116d-4a5a-4bbf-9a43-1f9052a0adea)

The following builds were skipped because they don't evaluate on aarch64-linux: emby

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
