From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ion: broken on darwin
Date: Mon, 03 Sep 2018 20:38:08 +0000
Message-ID: <46010.c418189819@nixpkgs.nixlore.dev>
In-Reply-To: <46010@nixpkgs.nixlore.dev>
References: <46010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46010#issuecomment-418189819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46010&attempt_id=fb8bd91a-0ec8-48b8-b52a-6c5b137549e2)

The following builds were skipped because they don't evaluate on x86_64-darwin: ion

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
