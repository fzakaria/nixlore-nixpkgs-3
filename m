From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] pkgs: pulseaudio -> pressureaudio; nixos: override when running a daemon
Date: Tue, 06 Mar 2018 14:08:16 +0000
Message-ID: <35374.c370792262@nixpkgs.nixlore.dev>
In-Reply-To: <35374@nixpkgs.nixlore.dev>
References: <35374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35374#issuecomment-370792262
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status report.

As I said in https://github.com/NixOS/nixpkgs/pull/35292#issuecomment-368217334

> Something very related I made: https://github.com/oxij/libcardiacarrest
> It describes the problems with PulseAudio in some detail (including direct pointers at the crazy code in the lib) and provides what seems to be a working solution for all of this shit.
> Will switch #35374 to using that after I come back to my senses from making the thing.

I switched this to `libcardiacarrest` and now rebuilding everything the nth time for `libcardiacarrest` v4+. On my laptop I'm running on v2 without any problems after applying patches from #36377, so it is very usable approach. But some apps do some crazy shit with PA API and fail to check for errors, so I had to fix some and add more PA shit to `libcardiacarrest` to fix others.

On v4 even official freedesktop PA tools gracefully fail as they should, so it's time to get excited. Will publish after I confirm Xfce and KDE work.
