From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iproute: include netem tools
Date: Wed, 11 Mar 2020 11:33:16 +0000
Message-ID: <82298.r372678306@nixpkgs.nixlore.dev>
In-Reply-To: <82298@nixpkgs.nixlore.dev>
References: <82298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82298#pullrequestreview-372678306
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unfortunately `HOSTCC` is still required as the compiled binaries need to be executed to generate the `*.dist` files (containing the distributions). I.e. in the current form this would unfortunately still break cross-compilation. But the `.dist`-files are indeed installed now.

I see two possibilities:
1) Only build `netem` when not cross-compiling
2) Fix the cross-compiling by making the host compiler available via `HOSTCC` (should be fine as only the resulting `.dist`-files are installed, not the binaries - seems like the preferable solution)
