From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud module: changing config doesn't propagate to the module
Date: Sun, 11 Nov 2018 22:49:38 +0000
Message-ID: <49783.c437712708@nixpkgs.nixlore.dev>
In-Reply-To: <49783@nixpkgs.nixlore.dev>
References: <49783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49783#issuecomment-437712708
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog that's a bit tough.

We have a `nextcloud-setup` unit, that's supposed to do the installation.

We use the `nextcloud-occ maintenance:install` command to install nextcloud (passing the configured database and adminpass settings as command parameters).

This CLI generates `${cfg.home}/config/config.php`, and installs nextcloud.

The script checks the presence of `${cfg.home}/config/config.php`, and skips installation on following starts.

If you now change configuration from the module, we won't run the install command again, as the config file already exists, and `nextcloud-setup` assumes nextcloud is already installed.
