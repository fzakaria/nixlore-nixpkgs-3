From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/light: add control options
Date: Thu, 18 Apr 2019 11:10:32 +0000
Message-ID: <59742.c484458065@nixpkgs.nixlore.dev>
In-Reply-To: <59742@nixpkgs.nixlore.dev>
References: <59742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59742#issuecomment-484458065
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd module change: #59827.

The polish of this built on top of the systemd change:

https://github.com/oxij/nixpkgs/commits/pull/59742-light-backlight
https://github.com/oxij/nixpkgs/commit/54cfd0b21c758c0ca5a0d03fd17a85be78441f11

IMHO the complexity of it warrants it to be merged to NixOS despite whatever anyone else says, making it work properly without conflicts and race conditions was quite a pain in the ass because everyone and their grandmother wrestles for backlight control on Linux+systemd. Good luck describing that in a wiki page without using exactly the code from my branch.

The end result in awesome, though. Finally, a proper backlight control via intel_backlight (i.e. properly granular, not just 15 ACPI steps) everywhere, including the linux ttys.
