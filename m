From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox is slower than firefox-bin
Date: Thu, 21 Jan 2021 05:42:19 +0000
Message-ID: <76484.c764394614@nixpkgs.nixlore.dev>
In-Reply-To: <76484@nixpkgs.nixlore.dev>
References: <76484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76484#issuecomment-764394614
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build firefox with clang+lld+lto+pgo here: https://github.com/S-NA/nixpkgs/tree/wip/firefox-pgo
It is the bare minimum for what needs to be done to have PGO.

Ideally there should be a script to help maintainers obtain the correct PGO profiles for firefox versions. As the branch stands you have to manually hunt down the PGO profiles from the mozilla-release mercurial repository, and use the corresponding changeset id in taskcluster to obtain the download links.

Another issue would be that it seems Mozilla only publishes PGO profiles for Linux meaning PGO on Darwin is not possible for now. Not that was something possible in the first place since performing LTO on Darwin is apparently broken (in nixpkgs).

Benchmarks show it brings nixpkg's firefox to comparable performance of Mozilla's firefox-bin.

Raw benchmark numbers
firefox with clang+lld+lto+pgo:
Iteration 1     62.71 runs/min
Iteration 2     62.08 runs/min
Iteration 3     62.84 runs/min
Iteration 4     62.94 runs/min
Iteration 5     63.52 runs/min
Iteration 6     63.19 runs/min
Iteration 7     60.45 runs/min
Iteration 8     62.82 runs/min
Iteration 9     63.28 runs/min
Iteration 10    62.19 runs/min
Arithmetic Mean:62.6 ± 0.63 (1.0%)

firefox-bin:
Iteration 1     62.69 runs/min
Iteration 2     62.49 runs/min
Iteration 3     60.64 runs/min
Iteration 4     62.02 runs/min
Iteration 5     61.49 runs/min
Iteration 6     63.66 runs/min
Iteration 7     62.98 runs/min
Iteration 8     62.94 runs/min
Iteration 9     61.17 runs/min
Iteration 10    63.22 runs/min
Arithmetic Mean:62.3 ± 0.70 (1.1%)
