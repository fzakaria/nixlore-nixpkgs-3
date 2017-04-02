From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Sun, 02 Apr 2017 12:05:44 +0000
Message-ID: <19703.c290982225@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#issuecomment-290982225
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also working on Nextcloud sub-service but for Nginx, so perhaps we can try to help each other. Anyway, I'm not copying Nextcloud into writable location but using it from nix store. You need to create directories for `config`, `data`, `apps` and optionally for `assets`. Unfortunately, custom `themes` location isn't yet supported. `config` directory you set with environment variable `NEXTCLOUD_CONFIG_DIR`. For others: `datadirectory`, `apps_paths` and `assetdirectory` in config.php. I would use `occ` to modify configurations in `config.php` so you don't need to worry about injecting or manipulating a PHP file yourself directly. If it helps at all, here's my nix configuration (which currently just my own nix configuration and extremely unpolished and work in progress): https://github.com/jluttine/nixos-configuration/blob/master/extra-services/nginx/nextcloud.nix.
