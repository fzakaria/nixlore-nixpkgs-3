From: "denibertovic" <denibertovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bluepy: init at 1.3.0
Date: Mon, 27 Apr 2020 17:18:53 +0000
Message-ID: <86064.c620120378@nixpkgs.nixlore.dev>
In-Reply-To: <86064@nixpkgs.nixlore.dev>
References: <86064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86064#issuecomment-620120378
X-GitHub-Login: denibertovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@georgewhewell I'm trying to test this out. This is my shell.nix:
```
with import <nixpkgs> {};
# I copied the default.nix from this PR locally
(let bluepy = pkgs.python3Packages.callPackage ./default.nix;

in pkgs.python3.withPackages (ps: [bluepy]) ).env
```
when I run nix-shell and then try to `import btle` in the python repl it says module not found.
What am I doing wrong?
