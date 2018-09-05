From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shells: Avoid overriding the environment for other child shells
Date: Wed, 05 Sep 2018 08:29:37 +0000
Message-ID: <45784.c418645301@nixpkgs.nixlore.dev>
In-Reply-To: <45784@nixpkgs.nixlore.dev>
References: <45784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45784#issuecomment-418645301
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does fix a rather unfortunate bug with `nix run`, where it will reset PATH if the parent shell isn't bash (or in a typical nixos graphical session which source `/etc/profile`).
