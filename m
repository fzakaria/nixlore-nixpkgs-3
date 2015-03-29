From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: improve cross platform support & fix licensing issues, resolves #7013
Date: Sun, 29 Mar 2015 05:25:23 +0000
Message-ID: <7047.c87360039@nixpkgs.nixlore.dev>
In-Reply-To: <7047@nixpkgs.nixlore.dev>
References: <7047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7047#issuecomment-87360039
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A work around for libmodplug was added when I updated the commit.

I don't believe that the issue is with those dependencies (gme, openjpeg, vid.stab, x265), this might be related to the recent cmake issues as they all use cmake.  They have all built successfully on the darwin hydra instance (except openjpeg, but I think I know how to fix that too) but the builds only recently are failing due to libc++abi #6942.
