From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell doesn't build because of gjs-internals dependency
Date: Tue, 29 Aug 2017 12:20:19 +0000
Message-ID: <28658.c325646238@nixpkgs.nixlore.dev>
In-Reply-To: <28658@nixpkgs.nixlore.dev>
References: <28658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28658#issuecomment-325646238
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right, the commit updating gjs was cherry-picked, i.e. existed in both branches (master and gcc6), and then we were hit by one of the rarer cases where 3-way merge "does the wrong thing" (in da9adb8fab40a3d) &ndash; the merge-base happens to be before the gjs updates (and revert), on gcc6 branch it was updated and on master it is *the same as in merge-base* (because updated and reverted), therefore it's conflict-less resolved to the updated version.  All descendants of that merge then inherited this, of course.
