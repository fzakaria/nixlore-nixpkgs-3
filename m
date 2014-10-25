From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: update 2.10.2 -> 2.11.1
Date: Sat, 25 Oct 2014 14:05:38 +0000
Message-ID: <4410.c60483968@nixpkgs.nixlore.dev>
In-Reply-To: <4410@nixpkgs.nixlore.dev>
References: <4410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4410#issuecomment-60483968
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What we could do:
- Patch fontconfig to use `$FONTCONFIG_FILE_2_11`, `$FONTCONFIG_FILE` and `/etc/fonts/fonts.conf`, in that order.
- On NixOS, set `$FONTCONFIG_FILE_2_11` to point to a 2.11 config and `$FONTCONFIG_FILE` to point to a 2.10 config. We would get rid of the latter at some point in the future.

This way, 2.10 binaries would still work on NixOS, and 2.11 binaries would use `/etc/fonts/fonts.conf` on non-NixOS systems.

Such a patch might even be acceptable upstream.
