From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary caches for Haskell packages with profiling enabled?
Date: Fri, 02 Oct 2015 16:34:41 +0000
Message-ID: <10143.c145080743@nixpkgs.nixlore.dev>
In-Reply-To: <10143@nixpkgs.nixlore.dev>
References: <10143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10143#issuecomment-145080743
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we enable profiling in the default package set, then every user will build or download those extra copies of the library regardless of whether they want profiling or not. Furthermore, build of packages like `pandoc` and `darcs` will compile their entire dependency tree with profiling versions included even though they'll never be used in the build of the executable. That's not exactly an ideal situation either.
