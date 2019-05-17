From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: Fix build with pkgsMusl.
Date: Fri, 17 May 2019 04:27:42 +0000
Message-ID: <61574.c493315045@nixpkgs.nixlore.dev>
In-Reply-To: <61574@nixpkgs.nixlore.dev>
References: <61574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61574#issuecomment-493315045
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively push the patch and autotools bits into a rebuild-avoiding optionalAttrs, but that's pretty ugly.  Nevermind, although it's what I did locally to avoid mass-rebuild when poking at this same issue:

https://github.com/dtzWill/nixpkgs/commits/nixos-dtz/pkgs/os-specific/linux/audit

(forgive references to 2.8.6, commit messages were written a bit sleepy-minded :innocent:)

Actually looks like I did a hack job of what you've done here ;).

I don't think autotools and friends ever really go in `depsBuildBuild`, honestly don't think it's really "blessed" to put anything there other than `buildPackages.stdenv.cc`.  The oracle of build-fu-and-shenanigans must be consulted! If available... :3.

----

I'd guess without the tools the build attempts to use the pre-generated configure which works for glibc but since it won't have the changes from the patch it doesn't for musl... does that fit?

As for generating it separately and once regardless of platform details -- in fact, while I don't know it's used much in nixpkgs this is precisely what nix itself does (kinda seen here, details are in plumbing elsewhere: https://github.com/NixOS/nix/blob/master/release.nix#L19 ), it generates a prestine source tarball first (generating the bits) and then uses the result everywhere.

I agree such a migration/change shouldn't be started as part of this PR, but perhaps an RFC or issue or something to discuss? If nothing else it'd be good to fix this before such a discussion concludes ;).
