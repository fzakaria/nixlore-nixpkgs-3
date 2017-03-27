From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopt.cpp: init at 0.6.2
Date: Mon, 27 Mar 2017 11:16:56 +0000
Message-ID: <23400.c289424300@nixpkgs.nixlore.dev>
In-Reply-To: <23400@nixpkgs.nixlore.dev>
References: <23400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23400#issuecomment-289424300
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting python in `nativeBuildInputs` make sense insofar that it runs on the build machine (native here refers to the build machine).

I agree with your point that if code generated for the host cannot run on the build machine, then the build machine cannot perform tests that involve executing said code, without some sort of compatibility mechanism.  As far as Hydra is concerned, I think it's always the case that build=host (at least such that host code can run on build).
