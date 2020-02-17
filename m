From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysam build fails: cython uses wrong python version
Date: Mon, 17 Feb 2020 13:39:31 +0000
Message-ID: <79548.c586998349@nixpkgs.nixlore.dev>
In-Reply-To: <79548@nixpkgs.nixlore.dev>
References: <79548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79548#issuecomment-586998349
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@unode I think I've found the problem, `htslib` and `samtools` have been upgraded to `1.10.2` and `1.10` respectively.

Building `pysam` against the old versions of `1.9` is still working.

Is the best way to move on, making hslib and samtools generic? .. allow for multiple versions? Almost the entire `bioinformatic` universe depends on those libraries ...

Alternatively, we probably have to downgrade the `htslib`, but the `delly` package has already started to use the new version of `htslib`.

I've created a mockup just to test building `pysam` in this branch:

* <https://github.com/scalavision/nixpkgs/tree/add-support-multiple-versions-htslib>

@jonringer, @jbedo, @nh2, @mimame what do you think?

Anyone else should be involved in this discussion?

I am still quite new to nix and nixpkgs, so maybe there are even better ways to do this ...
