From: "MDeltaX" <MDeltaX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Fri, 18 Oct 2019 16:16:54 +0000
Message-ID: <71283.c543816933@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-543816933
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My plan is to make musnix configuration directly available in nixpkgs, so that it gets more attention of contributors, of course I'd mention the source in every file and of course those changes would become their own git branch and of course I will mention it to musnix authors before I push those changes to Nixpgs. IMO, it's just not the right kind of Nix expression that should be staying outsourced in another repository. There are no real rapid changes like in firefox nightly and it's not a lot of complex, interdependent or unfree code. Look for example at the environment settings for LV plugins or rtirq.
The kernel will be the last though that I will integrate of this list.

> Mac OSX: very general question, so I'm gonna give a very general advice:
> Don't use closed source software, at all! ;)

I agree, my idea was to completely erase the Mac related code, that other contributors later, if necessary, add again as an automatic overlay instead of direct changes to the expressions.
I think this seperation of NixOS-related stuff and non-NixOS-related extra code should be done with the whole nixpkgs repo, will open an issue about that if not already done already.

> which zita tools are we missing or can be upgraded?

for example i see zita-njbridge, but where is zita-ajbridge.

The offical Discord client sucks because it works with neither Alsa nor apulse, only pulseaudio, and because it's written in HTML and javascript, it's slow and inefficient. I just wanted to mention, maybe we could even get the author of an alternative, Qt- & Alsa-based client to release the source, because he can't really have a financial incentive, and it would accelerate Ripcords development extremely. I would for a example add Jack connectivity then.
