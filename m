From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 2.6.3 -> 2.7.1
Date: Thu, 09 Jul 2015 08:40:07 +0000
Message-ID: <8712.c119875542@nixpkgs.nixlore.dev>
In-Reply-To: <8712@nixpkgs.nixlore.dev>
References: <8712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8712#issuecomment-119875542
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu
There aren't any breaking API changes in this release so it shouldn't break any packages linking against ffmpeg.  The last API breakage happened in (2.2 -> 2.3).  The only issue should be having to rebuild if any.

@andrewrk
To test it just find packages that build against ffmpeg and run `nix-build -A <package name> --pure` from the top level of the repo.  This is the easiest way without doing a lot of unnecessary builds.
