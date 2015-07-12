From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Huge performance regression in NixOS evaluation
Date: Sun, 12 Jul 2015 16:00:00 +0000
Message-ID: <8152.c120733904@nixpkgs.nixlore.dev>
In-Reply-To: <8152@nixpkgs.nixlore.dev>
References: <8152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8152#issuecomment-120733904
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking at the log of string concatenations between the 2 versions, and one of the big differences in recent version seems to be related to the package names which seems to be computed from the tarballs.

Also, I noticed that the number of concatenations of the cc-wrapper seems to have increased by ~40, which might induce some copies, as the generated script is ~4k.

Here are the raw results of the most frequents lines of the concatenated results, while running the latest nix with `nix-instantiate -A tests.kde4 ./release.nix`.  On the left we have release-14.12 branch, on the right we have the result from a branch for #7835 changes.

```
  27728                                                       |   29364
   4448 fi                                                    |    5618 fi
   1428 startNest                                             |    3278 /
   1360     # system profile.                                 |    3236 .tar
   1360     # If we can't find the program, fall back to the  |    1458     # system profile.
   1336 stopNest                                              |    1458     # If we can't find the program, fall back to the
   1152                                                       |    1112 kde-l10n
    550 :anon-2                                               |     566 :anon-2
    544 :anon-1                                               |     564 :anon-1
    486 null or string                                        |     534 }
    484 mkdir -p $out/'multi-user.target.wants'               |     524 mkdir -p $out/'multi-user.target.wants'
    464                 }                                     |     460 null or string
    424                                                       |     400 # you get tools like gcov, the manpages, etc. as well
    384 :anon-2:anon-1                                        |     400 wrap() {
    368 }                                                     |     400 # This confuses libtool.  So add it to the compiler t
    360 # you get tools like gcov, the manpages, etc. as well |     400 # (the *last* value counts, so ours should come first
```
