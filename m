From: "gamb" <gamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-platform: init at 6.2.1
Date: Sun, 24 Nov 2019 16:05:59 +0000
Message-ID: <73570.c557902460@nixpkgs.nixlore.dev>
In-Reply-To: <73570@nixpkgs.nixlore.dev>
References: <73570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73570#issuecomment-557902460
X-GitHub-Login: gamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCk Thanks. Good to sanity check that it's a pain for everyone then :smile: the BS thread I linked to should hopefully yield something.

Since 6.x I'm finding that `yarn` is OK installing `bs-platform` on NixOS:
```
> nix-shell --pure -E 'with import <nixpkgs> {}; mkShell { name = "bs-env"; buildInputs = [ python nodejs yarn ]; }' --run "yarn add bs-platform@6.2.1"
yarn add v1.17.3
info No lockfile found.
[1/4] Resolving packages...
[2/4] Fetching packages...
[3/4] Linking dependencies...
[4/4] Building fresh packages...
success Saved lockfile.
success Saved 1 new dependency.
info Direct dependencies
└─ bs-platform@6.2.1
info All dependencies
└─ bs-platform@6.2.1
Done in 128.95s.
```
But it's slow. This Nix expression definitely gets me closer to a shareable Reason/BS environment anyway, so thanks :)
