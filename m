From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make cross-compiling with the crossSystem argument work (v2)
Date: Fri, 13 Jan 2017 00:18:38 +0000
Message-ID: <21388.c272325330@nixpkgs.nixlore.dev>
In-Reply-To: <21388@nixpkgs.nixlore.dev>
References: <21388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21388#issuecomment-272325330
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently have not a good understanding on how stdenv works.
However I want nixos on my ARM boards too, so I do my best and give it a shoot.
When rebasing your pull request against current master,
I get the following evaluation error after, when trying to rebuild my system:
```
building Nix...
building the system configuration...
error: value is null while a Boolean was expected, at /etc/nixos/nixpkgs/pkgs/development/libraries/libxslt/default.nix:7:8
(use ‘--show-trace’ to show detailed location information)
```
This is the failing file: nixpkgs/pkgs/development/libraries/libxslt/default.nix
```
assert pythonSupport -> python2 != null;
assert pythonSupport -> libxml2.pythonSupport; # <--- this is failing line
```
you changed in libxml2/default.nix
```patch
-, pythonSupport ? (! stdenv ? cross) }:
+, pythonSupport ? null }:
```
As I said don't know enough about stdenv and cross compilation in this context to know what the right fix in this case would be...
