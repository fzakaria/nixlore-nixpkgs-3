From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: core packages: long interpreter lines with long nix store path prefix
Date: Sat, 23 Jun 2018 20:15:00 +0000
Message-ID: <10854.c399706001@nixpkgs.nixlore.dev>
In-Reply-To: <10854@nixpkgs.nixlore.dev>
References: <10854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10854#issuecomment-399706001
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix is not really made for having the store deeper than in `/nix/store`, since shebang lines are restricted to 127 bytes by the linux kernel (see `linux-headers…/include/linux/limits.h`)
As far as I know, having the nix store anywhere else is not supported.

As such I’m gonna close this issue now, feel free to reopen if some other solution is found.
