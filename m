From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Wed, 31 May 2017 14:24:43 +0000
Message-ID: <8247.c305202839@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-305202839
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I have no idea where it belongs.

I feel that a separate section in the Nixpkgs manual would be the right place. There should also be a link to that section somewhere in the sections that teach how to write expressions. And a separate section in the NixOS manual detailing the way the bundle gets linked into the default location or however it is supposed to be implemented.

> By derogation to that rule, on darwin

I am not sure if there really has to be a derogation for darwin. `$NIX_SSL_CERT_FILE` is already being set to the bundle in the user profile, wouldn’t it be better to alter the profile script to also check the default profile?
By the way, should the `$NIX_SSL_CERT_FILE` logic kick in only on non-NixOS? You are saying, this is an _override_ of the default location, but right now this override is used unconditionally. Do we expect the user to set it manually (and are going to remove this logic from the profile script)?
