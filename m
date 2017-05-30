From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: Don't change the rpath to point to gcc4.9
Date: Tue, 30 May 2017 07:40:30 +0000
Message-ID: <26213.c304799768@nixpkgs.nixlore.dev>
In-Reply-To: <26213@nixpkgs.nixlore.dev>
References: <26213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26213#issuecomment-304799768
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh: The CUDA compatibility table seems to allow for many different versions of GCC, but it does not mention version 4.9 (which is in place before the PR). It seems to me that CUDA is in fact compatible with most GCC versions, so I'd say to go for the default GCC of nixpkgs until tensorflow break. (With the added benefit to make tensorflow compatible with the rest of nixpkgs --- before this PR tensorflow is eg. incompatible with matplotlib)

Furthermore, if it is CUDA that requires a specifc GCC version, shouldn't the version-pinning happen in the CUDA package instead of tensorflow?

@FRidh: I do not know how to hardcode the path the compiler. Also, it does not seem that tensorflow requires the GCC at runtime in the current version. LLVM is used, according to https://www.tensorflow.org/performance/xla/
