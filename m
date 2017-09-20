From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible to add check for nix.conf validity before switching configuration?
Date: Wed, 20 Sep 2017 14:47:07 +0000
Message-ID: <29592.c330875217@nixpkgs.nixlore.dev>
In-Reply-To: <29592@nixpkgs.nixlore.dev>
References: <29592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29592#issuecomment-330875217
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra now that Nix actually knows valid option names in a first-class manner, perhaps a `nix check-config` subcommand in the 1.12 new UI would be a good addition? Then we could feed generated config files into Nix and see if they fail which would cause the entire switch to fail.

Alternately (or additionally), we could just make `extraOptions` into an attrset to minimize potential for error, since there's not really any case I can think of where you'd want freeform text.
