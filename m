From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List-generations and rollback to any configuration
Date: Thu, 21 Oct 2021 18:39:55 +0000
Message-ID: <24374.c948900470@nixpkgs.nixlore.dev>
In-Reply-To: <24374@nixpkgs.nixlore.dev>
References: <24374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24374#issuecomment-948900470
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those looking for a way to do this now:

 - Boot into the desired generation via the boot menu
 - Run `/run/current-system/bin/switch-to-configuration boot` ([source code](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/switch-to-configuration.pl))

This sets the current generation as the active one, with the advantage that you've just tested it's bootable.

via: https://www.reddit.com/r/NixOS/comments/ni9u5l/nixos_rollback_questions/

Added to wiki: https://nixos.wiki/wiki/NixOS#Generations
