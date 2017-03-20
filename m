From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: missing gschemas
Date: Mon, 20 Mar 2017 16:29:30 +0000
Message-ID: <23474.c287815860@nixpkgs.nixlore.dev>
In-Reply-To: <23474@nixpkgs.nixlore.dev>
References: <23474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23474#issuecomment-287815860
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two reasons: First, I have been reprimanded in the past for using `callPackage` on a thing that is not a package. More importantly, `callPackage` uses `makeOverrideable`, which will break the call to `makeScope` in the Qt 5 package set.

By the way, I'm putting together something to supplant `makeQtWrapper` and maybe `wrapGAppsHook` which would probably fix this by coincidence:
https://github.com/ttuegel/nixpkgs/tree/wrapProgramsHook
It may or may not be of interest.
