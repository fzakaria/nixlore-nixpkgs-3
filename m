From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythia: fix the run path its plugins are found on
Date: Thu, 17 Dec 2026 21:11:16 +0000
Message-ID: <603815.rc4969233680@nixpkgs.nixlore.dev>
In-Reply-To: <603815.rc4966535487@nixpkgs.nixlore.dev>
References: <603815@nixpkgs.nixlore.dev> <603815.rc4966535487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603815#discussion_r4969233680
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pythia/test-lhapdf-plugin.cc b/pkgs/by-name/py/pythia/test-lhapdf-plugin.cc

Done, the test now compiles `examples/main204.cc` from the tarball. It doesn't use the examples' Makefile, because that puts Pythia's lib directory on the program's own run path, and the point is that a program which only links Pythia finds the plugin.
