From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: fix and use nix-shell --pure to generate package lists [wip]
Date: Thu, 13 Oct 2016 21:14:18 +0000
Message-ID: <19531.c253640764@nixpkgs.nixlore.dev>
In-Reply-To: <19531@nixpkgs.nixlore.dev>
References: <19531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19531#issuecomment-253640764
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `--pure` won't work, because `nix-hash` isn't available. Is this the expected behavior?

```
development/r-modules > nix-shell generate-shell.nix --pure --command "nix-hash" 
nix-hash: command not found
```
