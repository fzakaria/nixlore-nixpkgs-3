From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armadillo: Correct dependencies
Date: Tue, 19 Jul 2016 11:00:59 +0000
Message-ID: <17076.c233599206@nixpkgs.nixlore.dev>
In-Reply-To: <17076@nixpkgs.nixlore.dev>
References: <17076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17076#issuecomment-233599206
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz: Thanks again for the review. I guess the two issues can be fixed in the following way:
- I think my macs file system is not case-sensitive, as changing `find_package(OpenBlas)` to `find_package(OpenBLAS)` now fixes the problem in the NixOS VM.
- Using `propagatedBuildInput` for `zlib` in `hdf5`

As soon as the `hdf5` propagation is done, I will rebase my commits.
