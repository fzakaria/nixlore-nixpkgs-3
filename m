From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 16:15:32 +0000
Message-ID: <12474.c172903316@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172903316
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One last point I made on IRC: 

> I'm also fine with us being generally GNU-based, but not unnecessarily so. I can't make /usr/bin/env gnu coreutils in darwin, and nor can folks installing it on other systems/distros. The impurities outside of Nix's control should be as minimal as possible.

Basically, as you say, " what matters is, what does the invoked shell script expect." Given that they generally run across all Unixes, most shebangs don't expect fancy features in either /bin/sh or /usr/bin/env, so I think it should generally be fine for us to use minimal implementations of at least the latter, and perhaps the former someday (but that's another can of worms we should discuss separately).

Anyone want to go ahead and make a couple of attributes in the NixOS module that governs the activation script, so we can plug and play with the /bin/sh and /usr/bin/env links? Ideally I'd like them to be nullable values that default to `${bash}/bin/bash` and `${coreutils}/bin/env`, but if null, we don't even create the symlinks at all. Mostly to allow those of us who are interested to experiment with killing the impurities altogether.
