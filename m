From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] more Mac-friendly gnuplot
Date: Mon, 11 Nov 2013 06:57:05 +0000
Message-ID: <1197.c28178021@nixpkgs.nixlore.dev>
In-Reply-To: <1197@nixpkgs.nixlore.dev>
References: <1197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1197#issuecomment-28178021
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so then people will automagically get different versions of gnuplot from the same derivation, based on whether the **builder** was run on a machine with aquaterm. I know we do have impurities in darwin, but this seems it could cause problems.

If there is a configure option available for it, IMO we would better make sure the build fails if the requested stuff isn't available, or something. People here expect to get (almost) the same thing when building the same thing on another machine. (It almost looks like we're trying to stop your contributions, but that's certainly not intentional.)
