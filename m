From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: racket broken since 6.10 introduced back in August
Date: Mon, 19 Nov 2018 08:36:09 +0000
Message-ID: <34576.c439811454@nixpkgs.nixlore.dev>
In-Reply-To: <34576@nixpkgs.nixlore.dev>
References: <34576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34576#issuecomment-439811454
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Answering myself to not leave anyone hanging: No. Racket loads dynamic libraries during runtime by looking at its `config.rktd`, symbol `lib-search-dirs`. I don't know why Linux and Darwin differ, but on Darwin, this is not initialized with either `DYLD_LIBRARY_PATH` nor `LD_LIBRARY_PATH`, and Darwin Racket does not look there when running. I will do something about this in a separate issue, this one can stay closed.
