From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium build cycling on Hydra
Date: Tue, 30 Oct 2018 20:34:11 +0000
Message-ID: <49442.c434459313@nixpkgs.nixlore.dev>
In-Reply-To: <49442@nixpkgs.nixlore.dev>
References: <49442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49442#issuecomment-434459313
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, so it started failing before switching to clang, which is simultaneously good and bad news ;-)
Let's hope, it can be resolved as part of https://github.com/NixOS/nix/issues/2493 as Eelco suggested.

Sorry, that I didn't catch this failure. I have now starred 
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.chromium.x86_64-linux and enabled notifications on hydra. That should mean, I get notified of such conditions, right? 

Unfortunately, the aborted jobs don't seem to have log files available. Do you have any hint as to what caused it to abort? @vcunat 
We don't happen to build chromium on a tmpfs, do we?

I'll keep an eye on https://hydra.nixos.org/build/83226757/nixlog/140/tail
If it goes through, can I re-attempt the version bump right away, or should I wait until the channel finishes?
