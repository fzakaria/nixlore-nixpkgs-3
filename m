From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Sun, 26 Feb 2017 14:06:13 +0000
Message-ID: <18842.c282558173@nixpkgs.nixlore.dev>
In-Reply-To: <18842@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#issuecomment-282558173
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also my guess was that it would also take some time, while this module is already useful.

Agreed, I just hope we don't have to make any changes later that could break many setups.

> How about leaving it ruleset null at the moment by default and moving default to example? Then user can set rules as they like.

Would probably be a good idea. Generally that obviously wouldn't be desirable but it would hopefully prevent SSH breakage (e.g. with `services.openssh.ports`).

But we should probably at least keep "# Check out https://wiki.nftables.org/ for better documentation." and fix the "# Allow anything in." comment.

> I saw your rfc, but I thought this pull request orthogonal.

It probably is (I initially feared this would cause too many problems later but I guess I was wrong since the module is pretty minimal and we can probably easily extend it).
