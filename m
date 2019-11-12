From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rng-tools: 6.7 -> 6.8
Date: Tue, 12 Nov 2019 16:52:27 +0000
Message-ID: <73007.c552982534@nixpkgs.nixlore.dev>
In-Reply-To: <73007@nixpkgs.nixlore.dev>
References: <73007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73007#issuecomment-552982534
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this v6.8 release `rngd` will prioritize faster hardware sources (hwrng, TPM, RDRAND) over software sources like jitterentropy, which may still be used as additional source if available. Plus the `jitterentropy` lib has shown [compliance with NIST SP800-90B](http://www.chronox.de/jent.html) as an example benchmark.
For me the concern about its quality is gone by now and I'm +1 on enabling it by default along other sources. The additional closure size is minimal (see further down).
I'll update this PR soon.

---

> Would it be possible to change enableFeature withJitterEntropy to withFeature

Upstream configure flag to add jitter source is `--enable-jitterentropy`  and not `--with-jitterentropy` like other features (`--with-pkcs11` for example).
So it has to be `enableFeature` here.

> and shouldn't harm entropy at all, only help it. 

Entropy is more complicated than that. You can actually harm it with too many sources gathering too many data points from not-so-unpredictable events. See Dan J. Bernstein on this topic:
http://blog.cr.yp.to/20140205-entropy.html
Plus another good read on the matter of randomness and entropy in general : https://www.2uo.de/myths-about-urandom/

> Additionally this will allow rngd to improve entropy on sandybridge systems.

Sandy Bridge has RDRAND I believe? Plus it would help rngd only if you don't have any other sources available. On my test system with RDRAND and TPM sources available, the average "input channel speed" remains the same with or without jitter source.

---

Regarding closure size (`nix path-info -sSh`) :
```console
# standard build without jitterentropy:
/nix/store/c00nxwcn3x3x1n87hidbgqgvln2xbwq8-rng-tools-6.8	  80.0K	  43.9M

# rng-tools build WITH jitterentropy:
/nix/store/xb347wd2bvqn1fh7p6db2b75lfdfm5i3-rng-tools-6.8	  97.3K	  43.9M
```
