From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cutegram
Date: Wed, 16 Dec 2015 15:05:13 +0000
Message-ID: <11684.c165134993@nixpkgs.nixlore.dev>
In-Reply-To: <11684@nixpkgs.nixlore.dev>
References: <11684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11684#issuecomment-165134993
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga A successful local build is not sufficient if it causes an _evaluation_ error on Travis. Even if the package builds locally for you, an evaluation error prevents anyone from using Travis in the future.

The version is not fixed. Nix looks at the `name` attribute to determine the package name and version:

```
nix-repl> builtins.parseDrvName "cutegram-v2.7.0-stable"
{ name = "cutegram-v2.7.0-stable"; version = ""; }
```
