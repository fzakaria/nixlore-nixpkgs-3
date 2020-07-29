From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Startx displayManager doesn't pass xserverArgs to X
Date: Wed, 29 Jul 2020 19:23:54 +0000
Message-ID: <80198.c665855348@nixpkgs.nixlore.dev>
In-Reply-To: <80198@nixpkgs.nixlore.dev>
References: <80198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80198#issuecomment-665855348
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos I have checked both NixOS configurations, with `xserver.displayManager.startx.enable = true` and `false`.

Both instantiate the same gpg-agent calling the same pinentry i.e, the corresponding gnupg and pinentry programs have identical hashes in the Nix store.

Unless I'm missing something obvious, it looks like a problem related to `startx` and the way it configures X at runtime.
