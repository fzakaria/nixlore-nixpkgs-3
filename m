From: "jmillerpdt" <jmillerpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: fix for bazel settings for intel mkl, dnnl
Date: Fri, 18 Oct 2019 13:33:54 +0000
Message-ID: <69454.c543749045@nixpkgs.nixlore.dev>
In-Reply-To: <69454@nixpkgs.nixlore.dev>
References: <69454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69454#issuecomment-543749045
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau It looks like Google pulled that page since releasing Tensorflow 2.0 and now is redirecting it.  It's possible to use wayback to look at the historical page, but here is [Intel's page](https://software.intel.com/en-us/articles/maximize-tensorflow-performance-on-cpu-considerations-and-recommendations-for-inference) on the same topic.  And, FWIW, it seems Anaconda now [defaults](https://software.intel.com/en-us/forums/intel-distribution-for-python/topic/783502) to using MKL.

Having these libraries should generally improve performance for those using CPUs.  While the MKL-DNN would generally qualify under most definitions of free (>= 1.x), the core MKL is shipped as binary so would not be available in Nix by default and has to be enabled per the [documentation](https://nixos.org/nixpkgs/manual/#how-to-use-intels-mkl-with-numpy-and-scipy).  For many people and Hydra, this change will be a no-op.  But for those performance focused, it would be easily available in a similar way to PyTorch and other libraries once they enable MKL in their site configuration.

It looks like you have 1.15 and 2.0 PR updates in progress, so I'm fine with this being rolled into those (I just don't want it to get lost).  Tensorflow 2.0 now enables Cuda by default and I'm unsure of the interaction with MKL and the Cuda piece, so it may be that MKL should only be enabled when Cuda is not enabled.  How you want to handle this depends on how you're planning to approach the "enabled by default" for Tensorflow 2.0 in Nix.
