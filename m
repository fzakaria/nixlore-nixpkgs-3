From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Wed, 13 Jul 2016 12:43:36 +0000
Message-ID: <16752.c232343438@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232343438
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to include the actual fix and add yet another wrapper script to make versioning possible (buildFHSUserEnv doesn't know about versions).

I also tried to dig out `pkgsi686Linux` and use it directly, bypassing an FHS env (https://github.com/phunehehe/nixpkgs/commit/cae1ca83ebb3072f30b6fe684afddcc0c0f750a8), but that didn't work out (still has the "mksdcard" error). I don't have any more clues in that direction.
