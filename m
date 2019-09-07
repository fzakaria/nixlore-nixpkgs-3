From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtmidi: add PulseAudio support
Date: Sat, 07 Sep 2019 07:31:18 +0000
Message-ID: <67553.c529082636@nixpkgs.nixlore.dev>
In-Reply-To: <67553@nixpkgs.nixlore.dev>
References: <67553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67553#issuecomment-529082636
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you change platforms to `unix` and use `with stdenv.lib;`?

rtmidi should work on Darwin and compiles on the 19.03 branch atm just fine, e.g. https://hydra.nixos.org/build/98258688

It also doesn't look like we need to check the platform when adding to buildInputs, as `alsaLib` is linux only and rtaudio builds on Hydra. Or am I'm missing something?

I've refactored usage of `std.lib`  though.
