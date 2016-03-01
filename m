From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc5: add libgccjit language
Date: Tue, 01 Mar 2016 01:48:49 +0000
Message-ID: <13400.c190488417@nixpkgs.nixlore.dev>
In-Reply-To: <13400@nixpkgs.nixlore.dev>
References: <13400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13400#issuecomment-190488417
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not within a month. I can look into setting up a benchmark for the next release cycle. Doing multiple outputs is also a bigger task than I expected, because, libgccjit.so depends on other files in gcc (I think, just rebuilding to verify), so there would be a third output for the shared stuff. I don't know yet, how to configure the gcc installation for that.
I propose merging with the flag disabled, as is. If benchmarks show `host-shared` not to be a problem, we can still consider splitting outputs.
