From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura: Re-enable OpenMP. Fixes #59901.
Date: Wed, 16 Sep 2020 16:18:01 +0000
Message-ID: <82820.c693513260@nixpkgs.nixlore.dev>
In-Reply-To: <82820@nixpkgs.nixlore.dev>
References: <82820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82820#issuecomment-693513260
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still important, but knowing whether there's an associated upstream bug report would be very useful.

I'm not aware of any upstream bug about this issue, or even what upstream is in this case:

 - Cura only accepts bugs that are reproducible with their appimage.  And they build openblas without openmp, thereby avoiding this bug.
 - It's possible that the bug is due to how PyQt sets up threads, who knows?
 - The other options are scipy or openblas.  However they likely want a small testcase triggering the bug (i.e. not involving cura).   I simply don't have the time to minimize this in the foreseeable future.

> Statistically how many times do you have to try to get corruption? Just so I know how much time to spend to repro it.

It happens more than 50% of the time, larger meshes are more likely to be corrupted.

> Do you need to quit Cura in between?

No.
