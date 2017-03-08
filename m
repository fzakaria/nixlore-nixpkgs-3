From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: Move catch_conflicts.py into subdirectory
Date: Wed, 08 Mar 2017 09:30:36 +0000
Message-ID: <23600.c284991758@nixpkgs.nixlore.dev>
In-Reply-To: <23600@nixpkgs.nixlore.dev>
References: <23600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23600#issuecomment-284991758
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, indeed, we could copy it in as well, still it would need a subdirectory, otherwise we get false positives. Out of this thought I came to the conclusion to run this in an empty directory in the store. That's IMO less fragile.

If it gets copied in, it would add the build directory to `sys.path`. What kind of false positives are you thinking of? In any case, you're right, having it in a separate directory is the safest.

> Regarding a comment: Since it's a tricky issue, maybe it's best to put a small README.md into the subdirectory? Then I could explain the reasoning better and if someone wonders what this weird construction is about there is a good chance that it helps to understand the original reasons.

You could refer to this PR:

> The file `catch_conflicts.py` is in a subdirectory because, if it isn't, the `/nix/store/` directory is added to `sys.path` causing a delay when building. See https://github.com/NixOS/nixpkgs/pull/23600
