From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: Always export environment variables for binutils
Date: Tue, 19 Dec 2017 07:15:17 +0000
Message-ID: <27415.c352659478@nixpkgs.nixlore.dev>
In-Reply-To: <27415@nixpkgs.nixlore.dev>
References: <27415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27415#issuecomment-352659478
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO we went in the wrong direction, we should have stopped (and should stop) exporting AR, AS, LD etc. [1] (everything but CC [2]) for cross rather than start exporting them for native, and provide the cross utilities under unprefixed names in the PATH instead. This would have avoided (and will avoid) much debugging and unnecessary workarounds against upstream build scripts, both for native and for cross packaging [3].

[1] This does not apply to BUILD_{var} and {var}_FOR_BUILD.
[2] CC is used consistently upstream and it smooths the difference between gcc and clang.
[3] For example `ed` will just build, without #32489.
