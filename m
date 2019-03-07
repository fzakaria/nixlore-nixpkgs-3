From: "pespin" <pespin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libosmocore: 0.12.1 -> 1.0.1
Date: Thu, 07 Mar 2019 23:39:11 +0000
Message-ID: <54778.c470745661@nixpkgs.nixlore.dev>
In-Reply-To: <54778@nixpkgs.nixlore.dev>
References: <54778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54778#issuecomment-470745661
X-GitHub-Login: pespin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, this issue I've never seen:
`./git-version-gen: fork: Resource temporarily unavailable`

There's something in libosmocore.git/git-version-gen that MacOS doesn't like. Since I never saw that kind of fork error on linux, I cannot say what usually causes that on MacOS. Maybe some binary being used not available? some system resource limit reached?

You could try adding "set -x" at the start of the script to log what the script runs, to have a better idea on where it fails. Perhaps running `./git-version-gen .tarball-version` before running ./configure to get the output correctly.
