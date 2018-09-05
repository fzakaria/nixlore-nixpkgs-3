From: "giovtorres" <giovtorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.9-2 -> 18.08.0-1
Date: Wed, 05 Sep 2018 02:01:43 +0000
Message-ID: <45925.c418574855@nixpkgs.nixlore.dev>
In-Reply-To: <45925@nixpkgs.nixlore.dev>
References: <45925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45925#issuecomment-418574855
X-GitHub-Login: giovtorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I help to maintain PySlurm.  The versioning could certainly be improved.  The version checks are sanity checks to make sure that PySlurm is compiled against the right version of Slurm.  This was necessary a few years back when there would be changes to `slurm.h` in the middle of branch, say the .5 micro version, and newer versions of PySlurm would then break for micro versions .1 thru .4.  Over the last 2 major/minor versions, however, I've noticed the API has stabilized quite a bit and this has become unnecessary, but that's not to say it can't happen again.

Switching between major or minor versions almost always requires updates to PySlurm that match the changes to the slurm headers and any code in the API that is wrapped or referenced by PySlurm.

I updated the test container to 18.08.0 over the weekend and I've started to update PySlurm for 18.08.0-1.
