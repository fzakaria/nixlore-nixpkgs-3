From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtmidi: add PulseAudio support
Date: Sat, 07 Sep 2019 07:37:10 +0000
Message-ID: <67553.c529083017@nixpkgs.nixlore.dev>
In-Reply-To: <67553@nixpkgs.nixlore.dev>
References: <67553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67553#issuecomment-529083017
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rtmidi should work on Darwin and compiles on the 19.03 branch atm just fine, e.g. https://hydra.nixos.org/build/98258688
>
> It also doesn't look like we need to check the platform when adding to buildInputs, as alsaLib is linux only and rtaudio builds on Hydra. Or am I'm missing something?

Not sure where I meant those things, `platforms.unix` is identical to `platforms; linux ++ darwin;`.
So it just makes sense to use `platforms.unix`.
