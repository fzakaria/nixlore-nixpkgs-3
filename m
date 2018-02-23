From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: racket broken since 6.10 introduced back in August
Date: Fri, 23 Feb 2018 22:25:20 +0000
Message-ID: <34576.c368156178@nixpkgs.nixlore.dev>
In-Reply-To: <34576@nixpkgs.nixlore.dev>
References: <34576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34576#issuecomment-368156178
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, they were from CoreFoundation. This is not about the link error, that's already solved and that's why racket-minimal builds.

But if I include `libiconv` in `buildInputs`, `(bytes-open-converter "UTF-8" "UTF-16")` will return a byte-converter. If I don't, it will return `#f` and break the example in the documentation. Even if libiconv is in `LD_LIBRARY_PATH`. I haven't looked at the exact configure output to understand why. There are lots of things in `LD_LIBRARY_PATH` that aren't in `buildInputs` and that seems to be fine.
