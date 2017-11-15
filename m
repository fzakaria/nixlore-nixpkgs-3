From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wesnoth MacOS
Date: Wed, 15 Nov 2017 16:01:03 +0000
Message-ID: <31701.c344638751@nixpkgs.nixlore.dev>
In-Reply-To: <31701@nixpkgs.nixlore.dev>
References: <31701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31701#issuecomment-344638751
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'll see if I can find anything on it. I remember something similar happening where an app would basically just assume that you are in a .app bundle if you were running macOS and want to get images and resources from there. Weird that there's no errors though.

Also: SDL tests need to be disabled to work on Hydra (something about being headless). It's just passing ```--disable-sdltest``` and ```--disable-smpegtest``` to configureFlags for them to work. Is there a way to do that for everything SDL-based derivation? (so far I've been adding them manually). Most likely Wesnoth will need it to to work correctly.
