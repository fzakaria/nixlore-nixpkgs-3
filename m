From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud module: changing config doesn't propagate to the module
Date: Mon, 12 Nov 2018 00:53:17 +0000
Message-ID: <49783.c437722304@nixpkgs.nixlore.dev>
In-Reply-To: <49783@nixpkgs.nixlore.dev>
References: <49783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49783#issuecomment-437722304
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm… Maybe it would be possible to generate the `${cfg.home}/config/config.php` somewhere in the store, and symlink to it? This way the next time `nextcloud-setup` runs it can in addition check whether `config.php` points to the correct store path.

Now, I don't really know what `nextcloud-occ` exactly does, so maybe it's not actually possible to do this because eg. one would need to re-run `maintenance:install` on certain configuration changes? In which case it'd be hard :/ but at least we can maybe make `nextcloud-setup` fail or something like that, so that the issue is at least noisy?
