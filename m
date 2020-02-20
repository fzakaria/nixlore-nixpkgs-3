From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysam build fails: cython uses wrong python version
Date: Thu, 20 Feb 2020 15:26:10 +0000
Message-ID: <79548.c589120703@nixpkgs.nixlore.dev>
In-Reply-To: <79548@nixpkgs.nixlore.dev>
References: <79548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79548#issuecomment-589120703
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like just patching for `import` isn't sufficient. Some of the SAM files used in `pysam` tests include invalid tags and other issues that appeared due to the header parsing strictness introduced in `samtools` `1.10.0`.

Since these are all test failures due to incorrect test data, I'm instead disabling tests until these issues are fixed in a future release of `pysam`. There's more on this at: https://github.com/pysam-developers/pysam/pull/890
