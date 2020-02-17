From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysam build fails: cython uses wrong python version
Date: Mon, 17 Feb 2020 21:09:56 +0000
Message-ID: <79548.c587160121@nixpkgs.nixlore.dev>
In-Reply-To: <79548@nixpkgs.nixlore.dev>
References: <79548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79548#issuecomment-587160121
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch jbedo/pysam@601db642dea31eef7c9a45024d1349816042ef01 does indeed resolve the issue, however there's another one in a later test:

```
  samtools view -bS example_user_header.sam > example_user_header.bam
  [E::sam_hrecs_error] Header line does not have a two character key at line 4: "@x1    A:2     B:5"
  samtools view: failed to add PG line to the header
  make: *** [Makefile:41: example_user_header.bam] Error 1
```

Can't see anything obviously wrong with the file but will keep digging.

That said this is clearly a pysam issue and we should resolve it upstream rather than pinning old versions of samtools/htslib.
