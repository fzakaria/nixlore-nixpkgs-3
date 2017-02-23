From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] R: 3.2.4 -> 3.3.2
Date: Thu, 23 Feb 2017 14:06:39 +0000
Message-ID: <22817.c281999928@nixpkgs.nixlore.dev>
In-Reply-To: <22817@nixpkgs.nixlore.dev>
References: <22817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22817#issuecomment-281999928
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it okay to update these and not the other package sets? Hopefully! :)

Unfortunately this fails the ['test-evaluation.nix' check](https://nixos.org/nixpkgs/manual/#testing-if-the-nix-expression-could-be-evaluated), looks like default.nix needs to be updated as well.  Not sure if that just means removing references to no-longer-existing packages or if there's more to it?

```
$ nix-build test-evaluation.nix --dry-run
error: attribute ‘BNSP’ missing, at /~~/pkgs/development/r-modules/default.nix:83:8
(use ‘--show-trace’ to show detailed location information)
```
