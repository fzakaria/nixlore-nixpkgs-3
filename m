From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souper: 2017-03-07 -> 2017.03.23
Date: Wed, 10 May 2017 20:59:21 +0000
Message-ID: <25683.c300610761@nixpkgs.nixlore.dev>
In-Reply-To: <25683@nixpkgs.nixlore.dev>
References: <25683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25683#issuecomment-300610761
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you can double confirm this using `nix-repl`:
```
nix-repl> builtins.parseDrvName "foo-bar-2017-03-23"
{ name = "foo-bar"; version = "2017-03-23"; }

nix-repl> builtins.parseDrvName "foo-bar-a2017-03-23"
{ name = "foo-bar-a2017"; version = "03-23"; }

nix-repl> builtins.compareVersions "2017-03-07" "2017-03-23"
-1

nix-repl> builtins.compareVersions "2017-03-07" "2017-03-07"
0

nix-repl>
```
