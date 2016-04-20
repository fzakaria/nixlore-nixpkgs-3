From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo vm: Add cairo as runtime dependency
Date: Wed, 20 Apr 2016 16:35:24 +0000
Message-ID: <14414.c212504173@nixpkgs.nixlore.dev>
In-Reply-To: <14414@nixpkgs.nixlore.dev>
References: <14414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14414#issuecomment-212504173
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a follow-on question if I may take up more of your time --

I have a first "alpha" version of a Pharo application that I want to distribute now. I would like to make it very easy to install on Linux and OSX. I am thinking that nixpkgs is a suitable distribution mechanism. (I know that Pharo has other options but I have found them a bit painful personally.) This is a graphical thingy that depends on Cairo (some details at https://github.com/snabbco/snabb/pull/873#issuecomment-212258564 if you are curious).

The first thing I need to do is make my image find libcairo. If I understand correctly I should update the derivation that builds the Pharo VM to create a text file listing the location of the libraries. Is that correct? (Or would I do this with a new derivation that separately creates just the text file?) If you have any hints on how to do this I would be grateful - including at what path I could store this text file such that the image can find it.

The second thing I need to do would seem to be automating the bootstrapping of the image. Just now I have started with the Moose-6.0 image (~100MB w/ changes file) and then hacked on that (somehow my image has ballooned to 942MB). I probably need to start with a more streamlined base image, run some headless code to merge in the right version of my software and run the test suite, then produce a modestly sized image for nixpkgs. Does that sound right? This would be a longer term activity but any relevant links would be appreciated!
