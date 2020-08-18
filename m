From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/caddy: add support for Caddy v2
Date: Tue, 18 Aug 2020 13:12:30 +0000
Message-ID: <86686.r469440521@nixpkgs.nixlore.dev>
In-Reply-To: <86686@nixpkgs.nixlore.dev>
References: <86686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86686#pullrequestreview-469440521
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`ExecReload = "${pkgs.coreutils}/bin/kill -USR1 $MAINPID";` should be changed to use `caddy reload --config ${path}` instead for Caddy 2 as USR1 signal is no longer supported.
