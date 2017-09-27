From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: question: should lib.cleanSource remove cmake cache files ?
Date: Wed, 27 Sep 2017 10:08:39 +0000
Message-ID: <29605.c332474682@nixpkgs.nixlore.dev>
In-Reply-To: <29605@nixpkgs.nixlore.dev>
References: <29605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29605#issuecomment-332474682
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should ignore build directories in general, but I don't think it's reasonable to find a way that works for all invocations. I'd say `cleanSource` and `cleanSourceFilter` (used in its implementation) should be seen more as building blocks for making project-specific source import functions, such as `builtins.filterSource (p: t: lib.cleanSourceFilter p t && baseNameOf p != "build")`. I've worked with some projects that have a directory named `build` which contains actual sources, and don't think it would be a good idea to exclude it by default.

One (somewhat orthogonal) way to handle this is to use out-of-tree builds when using nix-shell, i.e. `mkdir -p ~/builds/wireshark && cd ~/builds/wireshark && cmake ~/src/wireshark && make` as opposed to creating a build directory within wireshark's source dir, which is a little cleaner in general IMHO.
