From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcs: fix darwin build
Date: Sat, 20 Apr 2019 07:46:03 +0000
Message-ID: <59702.c485067380@nixpkgs.nixlore.dev>
In-Reply-To: <59702@nixpkgs.nixlore.dev>
References: <59702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59702#issuecomment-485067380
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting: for commit f11fd5d4e8801df18e8a5a8a823332b16b700a3c, on my macOS 10.12 machine, I observed the following:

* `nix-build -A rcs .` fails [1]: https://gist.github.com/strager/a6112c53167baa24a49abe51374cedd8
* `nix-shell -A rcs --pure` then `genericBuild` successfully builds and run tests [2]: https://gist.github.com/strager/ec14fbc7655fbf4f447f9850243e41ee

[1] with both sandbox=true and sandbox=false
[2] but then fails when installing, which is normal
