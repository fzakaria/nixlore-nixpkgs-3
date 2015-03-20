From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: linux file capabilities
Date: Fri, 20 Mar 2015 13:34:04 +0000
Message-ID: <6768.c84018289@nixpkgs.nixlore.dev>
In-Reply-To: <6768@nixpkgs.nixlore.dev>
References: <6768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-84018289
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Add support for setting extended attributes/setuid in nix store, NAR, etc. This will also require an access model, which will restrict unprivileged users from importing privileged packages in nixstore. This proposal is somewhat relative to https://github.com/NixOS/nix/pull/329 in terms of extending nixstore capabilities. 
> 
> pro
> - cleanest solution - no ugly hacks like /var/setuid-wrappers, etc.
> - privileged apps will benefit from nix features(multiple versions, etc.)
> - privileged apps won't require nixos modules or/and nixos at all.
> - this will make possible to use PaX/Grsecurity features and improve security as requested in https://github.com/NixOS/nix/issues/185
> 
> con
> - hard to implement
> - will require significant nixstore complication
> - requres @edolstra's blessing. And personally, I don't think such large thing could be merged with current type of management(no offense).

Also it requires non-trivial policy management inside Nix. Also, it
means that Nix has to behave very differently on Linux and on FreeBSD.
