From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: Setuid interface
Date: Wed, 08 Feb 2017 10:25:07 +0000
Message-ID: <22532.c278289230@nixpkgs.nixlore.dev>
In-Reply-To: <22532@nixpkgs.nixlore.dev>
References: <22532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22532#issuecomment-278289230
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on this.

One minor issue is the use of `passthru`, which is only available at evaluation time. So if you install a package by store path (e.g. `environment.systemPackages = [ (builtins.storePath /nix/store/...) ]`) then the setuid info is lost. This could be fixed by writing info about setuid programs to some file in `$out/nix-support`.
