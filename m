From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pass: correctness issues
Date: Sun, 26 Feb 2017 19:54:37 +0000
Message-ID: <23223.c282582083@nixpkgs.nixlore.dev>
In-Reply-To: <23223@nixpkgs.nixlore.dev>
References: <23223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23223#issuecomment-282582083
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hints about the completions. Fixed that with just `WITH_ALLCOMP=yes` because the default compdirs are the ones we want. The previous maintainers created them manually so that the Makefile would detect those.

Actually, we do want to override `PREFIX` because we're installing pass into a path like `/nix/store/nggxhsrlww2m4rny3dvjmlh63z9fx88x-password-store-1.7` and all dependencies are in similar prefixes. We don't have anything useful in `/usr` or any other common prefix. We're breaking the FHS intentionally to gain purity. That's also the reason we need a wrapper script to make all the needed executables available to pass.

I'm not yet sure how we will handle extensions, though, so I'll keep this issue open until we handled those. I haven't had a chance to look at that.
