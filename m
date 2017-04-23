From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: Fix the xsession parameters
Date: Sun, 23 Apr 2017 17:31:18 +0000
Message-ID: <25138.c296462401@nixpkgs.nixlore.dev>
In-Reply-To: <25138@nixpkgs.nixlore.dev>
References: <25138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25138#issuecomment-296462401
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Are you running `NixOS 17.03`? On `nixos-unstable` it seems like the `xsession` script doesn't actually get any parameters (at least that's the case on both of my GUI systems...).

> I actually find the current display-manager script too complex 

Agreed :smile:

> would actually prefer to have a script per desktop file instead of relying on shell scripts parsing.

I'd rather improve the documentation/comments and refactor the code. Normally I would expect that the `xsession` script is getting called like this: `/nix/store/XXX-xsession none\ +\ i3` which shouldn't be that problematic to parse (`$1=none\ +\ i3` or `$2`, if `$0=$1` which seems to be the case).
