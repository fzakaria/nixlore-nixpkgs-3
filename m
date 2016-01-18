From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg package set does not allow proper overriding of its elements
Date: Mon, 18 Jan 2016 08:21:05 +0000
Message-ID: <11944.c172459625@nixpkgs.nixlore.dev>
In-Reply-To: <11944@nixpkgs.nixlore.dev>
References: <11944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11944#issuecomment-172459625
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I don't see a good way how to avoid the fact that references within `xorg` are _directly_ bound via a recursive attribute map (without modifying the nixpkgs tree). That will need to change. Perhaps the `haskellPackages` style is currently the best-developed style that we have.

And I also had in mind something like @dezgeg for the default "user interface", because people often want to do such overrides, and I don't remember ever seeing desire to have a different semantics.
