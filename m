From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup (occ): nextcloud is not installed
Date: Mon, 08 Oct 2018 23:14:30 +0000
Message-ID: <48045.c428008590@nixpkgs.nixlore.dev>
In-Reply-To: <48045@nixpkgs.nixlore.dev>
References: <48045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48045#issuecomment-428008590
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can happen if you have some bogus state from an existing install, check out what happens immediately before the upgrade command: https://github.com/NixOS/nixpkgs/blob/583e9835a872c1a632369cce352bc7d58f228b3e/nixos/modules/services/web-apps/nextcloud.nix#L307-L312

Maybe try moving your existing `config.php` out of the way and restarting `nextcloud-setup.service`.
