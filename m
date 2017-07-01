From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: improve response file parsing speed
Date: Sat, 01 Jul 2017 01:22:04 +0000
Message-ID: <26974.c312402193@nixpkgs.nixlore.dev>
In-Reply-To: <26974@nixpkgs.nixlore.dev>
References: <26974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26974#issuecomment-312402193
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If C++ is an option for early Nix bootstrap, I made updated version available at the [cpp branch](https://github.com/orivej/expand-compiler-args/blob/cpp/expand-compiler-args.cpp). The only semantical change was about handling incorrect .rsp files as gcc, e.g. `normal arg and 'unclosed arg with trailing\` is now parsed as `normal arg and 'unclosed arg with trailing'`.

Current timings of parsing [responsefile.txt](https://github.com/NixOS/nixpkgs/files/1116415/responsefile.txt) with C, `staging`, and `master` versions of `expandResponseParams` are: 0m0.013s, 0m2.110s, and 3m25.268s. (Actual C parser completes under 2ms, the rest must be Bash overhead.)
