From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix git annex: fix sha256 hash
Date: Mon, 15 May 2017 09:57:35 +0000
Message-ID: <25758.c301430704@nixpkgs.nixlore.dev>
In-Reply-To: <25758@nixpkgs.nixlore.dev>
References: <25758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25758#issuecomment-301430704
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is git 2.13.0:

git bisect start
bad: [5d6c76dd50344753c611b0e73d705695e5c6cfca] git-annex: make sure the test suite runs with git-annex-shell in $PATH
git bisect bad 5d6c76dd50344753c611b0e73d705695e5c6cfca
good: [f2e100ca85994c6edab06d3b4aba612a8f7eba4c] Merge pull request #25616 from Ma27/package/activator/remove
git bisect good f2e100ca85994c6edab06d3b4aba612a8f7eba4c
bad: [18bad38d3d928b7dd9ee09a38249dbeb217d34d1] pythonPackages.callPackage to make it easier to call expressions that take many python packages
git bisect bad 18bad38d3d928b7dd9ee09a38249dbeb217d34d1
bad: [2dcc5bbb5d0aafd1b457e7decca67f5176fc177b] cmark: cmake in nativeBuildInputs
git bisect bad 2dcc5bbb5d0aafd1b457e7decca67f5176fc177b
bad: [2f6437393b33d6a32a2110d4e63f8420754c7a2f] Merge pull request #25669 from flosse/no-maintainer-anymore
git bisect bad 2f6437393b33d6a32a2110d4e63f8420754c7a2f
bad: [cb133234d7333868017ca9dc216b16556133e16d] Merge pull request #25664 from NeQuissimus/git_2_13_0
git bisect bad cb133234d7333868017ca9dc216b16556133e16d
good: [c6c7197c7dc5355ff587da9996330bb72afcb8f7] lnav: 0.8.1 -> 0.8.2
git bisect good c6c7197c7dc5355ff587da9996330bb72afcb8f7
good: [7b211da119589fa5d2889a0e399f208ba56149d3] Merge pull request #25531 from Infinisil/fix/ipfs-dataDir
git bisect good 7b211da119589fa5d2889a0e399f208ba56149d3
bad: [ce8662e693b5756e8457d94bb1765d853310afdb] git: 2.12.2 -> 2.13.0
git bisect bad ce8662e693b5756e8457d94bb1765d853310afdb
first bad commit: [ce8662e693b5756e8457d94bb1765d853310afdb] git: 2.12.2 -> 2.13.0
