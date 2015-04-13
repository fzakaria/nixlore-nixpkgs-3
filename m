From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh.listenAddresses cause an infinite recursion
Date: Mon, 13 Apr 2015 06:55:25 +0000
Message-ID: <7354.c92235847@nixpkgs.nixlore.dev>
In-Reply-To: <7354@nixpkgs.nixlore.dev>
References: <7354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7354#issuecomment-92235847
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, after reading PR #6794 I changed `{config, pkgs, ...}:` to `{config, pkgs, lib, ...}:` and `with pkgs.lib;` to `with lib;`

Now I get a new error: `error: anonymous function at "/etc/nixos/nixpkgs/nixos/modules/services/networking/ssh/sshd.nix":382:29 called with unexpected argument ‘_module’, at undefined position`

Is this another issue or a new follow-up error.
