From: "jrobinson-uk" <jrobinson-uk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab fails to start after 2682ba6 "update rubygems version" on 17.09
Date: Tue, 27 Mar 2018 19:32:02 +0000
Message-ID: <36306.c376647063@nixpkgs.nixlore.dev>
In-Reply-To: <36306@nixpkgs.nixlore.dev>
References: <36306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36306#issuecomment-376647063
X-GitHub-Login: jrobinson-uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@t184256 Think I've got this right
- Clone nixpkgs
- checkout `release-17.09` branch
- revert d09e425
- add path to configuration.nix
- rebase
- nixos-rebuild switch

I then get

```
error: file ‘nixos-config’ was not found in the Nix search path (add it using $NIX_PATH or -I), at ~/repos/nixpkgs/nixos/default.nix:1:60
```
