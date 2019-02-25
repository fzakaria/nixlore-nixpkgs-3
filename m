From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use C++ 11 for MySQL 5.7 to fix build in mac
Date: Mon, 25 Feb 2019 22:15:31 +0000
Message-ID: <56384.c467205990@nixpkgs.nixlore.dev>
In-Reply-To: <56384@nixpkgs.nixlore.dev>
References: <56384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56384#issuecomment-467205990
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `-std=c++11` compilation flag instead; maybe by adding `CXXFLAGS = "-std=c++11";` to the nix file.

The tests can be run with `nix-build nixos/tests/mysql.nix`, but only on Linux.
