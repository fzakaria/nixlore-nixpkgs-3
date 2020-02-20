From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysam build fails: cython uses wrong python version
Date: Thu, 20 Feb 2020 12:03:34 +0000
Message-ID: <79548.c588987035@nixpkgs.nixlore.dev>
In-Reply-To: <79548@nixpkgs.nixlore.dev>
References: <79548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79548#issuecomment-588987035
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rollf Thanks for this reference.

Seems like all the involved parts are patched or on the way to be.
To unblock this we can disable tests for now and re-enable once a new release of `pysam` comes out.

There is an open issue for the use of `import` at https://github.com/pysam-developers/pysam/pull/890 . I'll include the patch from @jbedo above in https://github.com/NixOS/nixpkgs/pull/80360. We can remove the patch once `pysam` makes a new release.
