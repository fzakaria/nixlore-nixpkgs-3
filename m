From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mysql80: init at 8.0.17
Date: Sun, 11 Aug 2019 08:06:56 +0000
Message-ID: <65221.c520208952@nixpkgs.nixlore.dev>
In-Reply-To: <65221@nixpkgs.nixlore.dev>
References: <65221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65221#issuecomment-520208952
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have cleaned it up and consider it ready to merge (as a single squashed commit).

Some notes:
1. `8.0-gc-sections.patch` is not needed because mysql checks if `-fuse-ld=gold` works before enabling it.
2. mysql abi check fails with the default Linux stdenv due to #44530. It is not obvious that we should fix that and it is not fixed yet, so I have included a workaround for mysql.
3. mysqlrouter fails to build on Darwin because it uses `std::shared_timed_mutex` that requires MACOSX_DEPLOYMENT_TARGET to be at least 10.12. I have set it, but disable mysqlrouter anyway because it is difficult to package it properly (it may require changing INSTALL_LAYOUT from STANDALONE to something else), and because it seems possible to package mysqlrouter separately from mysql.
