From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil
Date: Fri, 10 Aug 2018 19:31:11 +0000
Message-ID: <44847.c412182931@nixpkgs.nixlore.dev>
In-Reply-To: <44847@nixpkgs.nixlore.dev>
References: <44847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44847#issuecomment-412182931
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timeouts on ofborg are not uncommon since ofborg uses community-provided build machines that don't guarantee good performance. These packages usually build on hydra (higher time limit and better performance), so it should be fine without any changes.

To force gcc on darwin, you can add `stdenv = gccStdenv;` for the package in `all-packages.nix`,  see other examples there. No guarantees, it may time out on ofborg as well. But feel free to give it a try.
