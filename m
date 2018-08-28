From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granite: 5.0 -> 5.1.0
Date: Tue, 28 Aug 2018 00:01:27 +0000
Message-ID: <45688.c416407054@nixpkgs.nixlore.dev>
In-Reply-To: <45688@nixpkgs.nixlore.dev>
References: <45688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45688#issuecomment-416407054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45688&attempt_id=c1f6673f-2749-4a19-a4a7-10347f9686b8)

The following builds were skipped because they don't evaluate on x86_64-darwin: granite, transporter, tootle, sequeler, regextester, spice-up, pantheon.pantheon-terminal, nasc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
