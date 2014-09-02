From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Small changes to the logic how stdenvLinux handles the gcc wrapper
Date: Tue, 02 Sep 2014 09:55:08 +0000
Message-ID: <3833.c54130645@nixpkgs.nixlore.dev>
In-Reply-To: <3833@nixpkgs.nixlore.dev>
References: <3833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3833#issuecomment-54130645
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, no behavior/semantic change.

The idea is, that the first commit doesn't even change the hashes at all, so the bulk of the review can be verified by nix hashes that it doesn't change behavior.  All the behavior change is in the second commit.

This is not a switch to single-threaded Perl, it was always like this, as documented in the commit message (quite long, sorry): https://github.com/nilcons-contrib/nixpkgs/commit/97612a77ebd34397e99a99988536818561c4edee

Just previously the behavior was so hidden in the lazy/callback/overriding mechanism that it was hard to see.  And I didn't enable multi-threaded Perl for the intermediate Perl as a fix, because when I tried, I found out that the bootstrap libc misses some pthread stuff that would be needed.  So in that sense, yes, the single-threaded Perl gives us some libc freedom, but we already need that freedom :)
