From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrm-backend: 5.15.0 -> 5.16.3
Date: Fri, 23 Mar 2018 20:00:27 +0000
Message-ID: <37072.c375782150@nixpkgs.nixlore.dev>
In-Reply-To: <37072@nixpkgs.nixlore.dev>
References: <37072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37072#issuecomment-375782150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37072&attempt_id=939b1b41-d82d-41e6-8c5d-6d28cadef606)

The following builds were skipped because they don't evaluate on x86_64-darwin: osrm-backend

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
