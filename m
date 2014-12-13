From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Sat, 13 Dec 2014 08:38:49 +0000
Message-ID: <5246.c66869684@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-66869684
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c yeah this is only one use case, this is not such an easy problem. I guess separate service definitions for user services could be a solution, but well then we are already talking about service abstraction layer.
> I think sepparation is needed, so people will have clear idea what they are dealing with and know limits when writing services, currently everyone is "happy" with systemd, but on the other hand are using my https://github.com/kiberpipa/nix-rehash user services, which i'm not willing to support in such hackish way.

I wonder what will be the next thing to break — broken logging of
service startup errors was considered minor, impossibility of anything
like startx was said to be a niche problem (there I am, debugging small
problems related to fully hand-written boot sequence), but bugs with 
swap in fstab seem to be generally annoying.

> **Honestly i'm quite limited with systemd, because i can't write services for other process managers and it hurts everytime i write service i could use elsewhere (user services, docker, osx,..).**

And then, sometimes the service needs just a start script and stop 
script — without any management (having proper service management is not
always cost-effective).

By the way, is preStop script implied to be capable to properly tell
service to stop? 

> I'm still waiting for response @lethalman @wmertens @edolstra @rbvermaa @nbp @iElectric? I would like to solve this so i could continue develop nix user services and docker services.

Well, I am so not OK with SystemD that I will be willing to join you 
even for a fork-first-merge-later scenario…
