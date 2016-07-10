From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 32 bits builds?
Date: Sun, 10 Jul 2016 18:35:14 +0000
Message-ID: <16829.c231603705@nixpkgs.nixlore.dev>
In-Reply-To: <16829@nixpkgs.nixlore.dev>
References: <16829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16829#issuecomment-231603705
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Considering the amount of work involved in compiling e.g. gcc, as an end-user I would like to see a link to Hydra on stderr showing an URL to the build if it exists and otherwise something explicit like "You requested to install package foo from source as it is _not_ supported by design on Hydra".

I understand that in the general model there might be other caches, and there should probably be additional APIs, but if such features were available I would have actually known something and this issue wouldn't have required any diagnosis anymore. Additionally, there could be a popcon like system for detecting which packages are often installed and this could drive Hydra again, etc.

Thanks for your replies; I don't really see why a release would exist (as in that an URL nixos.org/channels/<release> exist) _without_ everything available on Hydra. Considering that "we" want Nix to be a higher standard than other systems, this is one of the properties which I would expect to hold. Breaking these kind of invariants breaks the user experience.

Is that too much to expect? Is there a particular reason why it's a bad idea to expect this?
