From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Mon, 07 Aug 2017 02:03:04 +0000
Message-ID: <27344.c320550962@nixpkgs.nixlore.dev>
In-Reply-To: <27344@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#issuecomment-320550962
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I ended up rebasing on top of the commit before the gcc breakage so it's all good to go.

This package fails to build due to later commits to master (on Darwin), but its due a gcc breaking and not any of the packages in this PR. Once #27889 is fixed it will build fine. The Darwin version fails on the CI server due to being merged into master before building, but it builds fine locally when not merged.
