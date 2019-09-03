From: "tscholak" <tscholak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Tue, 03 Sep 2019 17:49:47 +0000
Message-ID: <65041.c527566740@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-527566740
X-GitHub-Login: tscholak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stites I've been pushing nix for hasktorch on three different platforms in parallel: Darwin, Docker, and NixOS native. 

1. On Darwin, I never got past that SIGBUS issue mentioned above. I suspect it has todo with wrong linking. I had SIGBUS issues before in an unrelated project when I linked the wrong mkl libraries (using the ILP64 interface instead of the LP64 interface to mkl, https://software.intel.com/en-us/mkl-macos-developer-guide-using-the-ilp64-interface-vs-lp64-interface).
2. On Docker, I encountered different fatal errors during testing, referenced here: https://github.com/stites/pytorch-world/issues/7.
3. On NixOS native, I was able to develop a suite of working nix derivations for hasktorch and its examples, https://github.com/hasktorch/hasktorch/pull/165.

I didn't try anything with CUDA yet. The only CUDA-enabled hardware that is available to me right now is running ubuntu and shared with a bunch of other people, so I can't just install nix there. I will need to use `nvidia-docker` on that machine which brings us back to 2.
