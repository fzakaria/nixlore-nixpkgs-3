From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Mon, 23 Oct 2017 18:20:52 +0000
Message-ID: <30399.c338750971@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-338750971
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gabriel439
The code with the `assert` was intended for a hypothetical future version of Nix 1.11 in which the `fetchTarball` command works as it does in Nix 1.12. I don't know if we should be promulgating code that is designed to handle versions of Nix 1.11 other than the most recent version.

The more complex version test is because of the following issue with the `nixUnstable` prerelease:
```
nix-repl> builtins.nixVersion
"1.12pre5619_346aeee1"
nix-repl> builtins.compareVersions "1.12" "1.12.1
-1
nix-repl> builtins.compareVersions "1.12" builtins.nixVersion
1
```
