From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcftools: init at 1.3.1
Date: Tue, 21 Jun 2016 13:48:33 +0000
Message-ID: <16379.c227445028@nixpkgs.nixlore.dev>
In-Reply-To: <16379@nixpkgs.nixlore.dev>
References: <16379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16379#issuecomment-227445028
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> HTSlib also should to be added for providing by itself bgzip, htsfile, and tabix utilities? And if the answer is yes, both samtools and bcftools linked to it?

So `{sam,bcf}tools` currently build against a bundled copy of `htslib`? In that case, it would indeed be much nicer to to package `htslib` separately and use the `--with-htslib` to build the *tools against that instead of the bundled cruft.

One last detail: when adding multiple commits like this, try to keep everything working in between. As it is now, you first add a package referencing `maintainers.mimadrid`, but that variable is only added in the next commit. Evaluation in between the two commits is broken, making e.g. `git bisect` more difficult.
