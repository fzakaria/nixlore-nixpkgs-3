From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: init at 2.59c
Date: Thu, 23 Apr 2020 20:13:00 +0000
Message-ID: <76645.c618640082@nixpkgs.nixlore.dev>
In-Reply-To: <76645@nixpkgs.nixlore.dev>
References: <76645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76645#issuecomment-618640082
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine on my machine. Just started a testrun, but I'm not expecting much issues.

One issue though, it seems like afl-clang++ is not wrapped correctly (try compiling a C++ binary, it will error with missing headers). Not sure about afl-clang, but it probably falls back (as shown earlier in the PR I made against aflplusplus) to the C compiler. Just started a run and aflplusplus seems to run stable with a binary compiled with afl-clang-fast++.

So if that wrapping issue is fixed, I think this can be merged.
