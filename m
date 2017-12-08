From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Intel Parallel Studio stdenv
Date: Fri, 08 Dec 2017 16:24:46 +0000
Message-ID: <32434.c350305917@nixpkgs.nixlore.dev>
In-Reply-To: <32434@nixpkgs.nixlore.dev>
References: <32434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32434#issuecomment-350305917
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that's even better! Looking at their code, it looks like they depend on it already being installed somewhere (https://github.com/BlueBrain/bbp-nixpkgs/blob/e4549bea9fddc95e77de144b7c0bdee92e5b1f90/proprietary/icc-native/default.nix#L7), so one change we'll need to make is to make it run the actual installer to produce an install in the /nix store so the expression can be free of impurities.

@yegortimoshenko do you have any ideas on what might be a better name than iccStdenv?  Maybe iccStdenvInstaller?

I'll try to hack on this this weekend, since I have some projects that I want to be able to build with icc.
