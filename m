From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kakoune: Prefix version with 'v'
Date: Sun, 18 Nov 2018 19:20:04 +0000
Message-ID: <50617.c439718065@nixpkgs.nixlore.dev>
In-Reply-To: <50617@nixpkgs.nixlore.dev>
References: <50617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50617#issuecomment-439718065
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be more informative here, the reason is because nix will parse that to find the package name on one side, and the version number on the other.

With what you were doing it would have ended like this :
```nix
nix-repl> test = "kakoune-unstable-v2018.10.27"
nix-repl> builtins.parseDrvName test
{ name = "kakoune-unstable-v2018.10.27"; version = ""; }
```
