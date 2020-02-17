From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysam build fails: cython uses wrong python version
Date: Mon, 17 Feb 2020 15:05:10 +0000
Message-ID: <79548.c587036067@nixpkgs.nixlore.dev>
In-Reply-To: <79548@nixpkgs.nixlore.dev>
References: <79548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79548#issuecomment-587036067
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@scalavision sorry I haven't found the time to get to this.

If your diagnostic is correct we might need to bring this issue to the [`pysam`](https://github.com/pysam-developers/pysam) developers. From nixpkgs side, the only safe option is to pin `pysam` to a specific `samtools`/`htslib` version.

If you can try, does updating nixpkgs `pysam` to use the latest github commit solve the compatibility issues?

As for the cython warning, I feel tempted to also report this to the `pysam` developers. We can try to fix it on our side but ultimately this should be fixed in `pysam`'s `setup.py`.
