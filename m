From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible to add check for nix.conf validity before switching configuration?
Date: Tue, 24 Apr 2018 13:37:08 +0000
Message-ID: <29592.c383933168@nixpkgs.nixlore.dev>
In-Reply-To: <29592@nixpkgs.nixlore.dev>
References: <29592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29592#issuecomment-383933168
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this, and not for the first time... let's see if it can be the last time I do a dance kludging around a broken /etc/nix/nix.conf (I always forget you can chase down a working generation and switch/activate it).

> nix check-config subcommand in the 1.12 new UI

This would be great.

> Alternately (or additionally), we could just make extraOptions into an attrset to minimize potential for error, since there's not really any case I can think of where you'd want freeform text.

Agreed! Although we may want to instead introduce a new option (not sure what to call it)--so that the existing `extraOptions` usage doesn't break and "in case" attributes are somehow deficient in the future or in ways we didn't think of.
