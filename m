From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Enable parallel building for CMake based projects by default
Date: Thu, 14 Dec 2017 00:40:43 +0000
Message-ID: <32271.c351571748@nixpkgs.nixlore.dev>
In-Reply-To: <32271@nixpkgs.nixlore.dev>
References: <32271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32271#issuecomment-351571748
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I had noticed that large rebuilds were sometimes pushing load to a multiple of --cores on my machine, but I never really found the culprit. Hopefully this are most of the cases.

I have identified two more cases. First, `qtwebengine` (both 5.6 and 5.9) uses Make to generate Ninja build files and invoke Ninja (without limiting load average). Second, `ghc` compilation is multithreaded (`./Setup build` effectively launches `ghc ... -j$(nproc)`), and in practice this easily leads to the number of running threads quadratic in the number of Nix max jobs. (Hence the performance of each Linux thread really becomes inversely proportional to the number of CPU threads.)
