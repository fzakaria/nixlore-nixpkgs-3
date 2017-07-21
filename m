From: "conradsnicta" <conradsnicta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnss-sdr: init at 0.0.9 (and patch armadillo's buildInputs)
Date: Fri, 21 Jul 2017 01:20:39 +0000
Message-ID: <27505.c316874852@nixpkgs.nixlore.dev>
In-Reply-To: <27505@nixpkgs.nixlore.dev>
References: <27505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27505#issuecomment-316874852
X-GitHub-Login: conradsnicta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jameysharp @juliendehos @knedlsepp 

Unfortunately it can't be guaranteed that OpenBLAS comes with LAPACK. Last time I checked, the super-wise folks at Debian build their version of OpenBLAS without LAPACK. Debian stuff then propagates to Ubuntu, and we end up with a royal mess.

Armadillo needs to support various Linux-based operating systems, so it can't assume that OpenBLAS comes with LAPACK built in.

Armadillo's cmake installer simply enables LAPACK support if LAPACK is detected.  If an untainted version of OpenBLAS is on the system, it should use LAPACK functions from OpenBLAS instead of standard LAPACK. This is due to the linker simply finding the appropriate functions in OpenBLAS first.

In other words, in addition to OpenBLAS, I suggest having a standard version of LAPACK on the system.
