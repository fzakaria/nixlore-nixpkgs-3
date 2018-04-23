From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notmuch: build broken with gnupg 2.2.6 (18.03)
Date: Mon, 23 Apr 2018 14:13:19 +0000
Message-ID: <39124.c383589956@nixpkgs.nixlore.dev>
In-Reply-To: <39124@nixpkgs.nixlore.dev>
References: <39124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39124#issuecomment-383589956
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji we sure can simply override `gpgme` and `libgpg-error` for `notmuch`, but not sure if maintaining multiple versions is more work than just bumping what's needed.

https://github.com/systemd/systemd/commit/848e863acc51ecfb0f3955c498874588201d9130 fixes the systemd build - I cherry-picked everything needed and filed PR #39369.
