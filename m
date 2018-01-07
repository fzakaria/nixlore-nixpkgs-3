From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Sun, 07 Jan 2018 17:11:50 +0000
Message-ID: <19703.c355837114@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#issuecomment-355837114
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@florianjacob FYI, here's something that I did: https://github.com/jluttine/nixos-configuration/tree/pilvi-nextcloud/extra-services/nextcloud

Not sure if that works as it is now, but some things to note:
- Nextcloud is used from store
- Stateful directories (and their permissions) are set properly
- Runs Nextcloud upgrade migrations automatically (relevant when package is upgraded)
- Installs Nextcloud automatically if it's not yet installed (e.g., first time it is enabled)

I tried to achieve the following:
- Make database and socket configurations modular, that is, the user could easily use mysql or postgresql or define their own, or the user could choose between uwsgi and php-fpm or define their own. I guess this worked but it wasn't very pretty implementation..
- Appstore disabled and thus apps are managed via nix. However, I wasn't able to build even the basic apps such as calendar and contacts. But otherwise the app paths were set properly to nginx configurations and config.php.
- Support multiple Nextcloud installations. This started to make the configuration way too complex. I would drop this idea as it's not supported in most of the other webapps either.

Just in case those help. I spent quite many days on those (waaaay too many) so if they are useful, that's great.
