From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud module: changing config doesn't propagate to the module
Date: Sun, 14 Apr 2019 22:30:31 +0000
Message-ID: <49783.c483063922@nixpkgs.nixlore.dev>
In-Reply-To: <49783@nixpkgs.nixlore.dev>
References: <49783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49783#issuecomment-483063922
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now urhm, I'm investigating the module a bit deeper, and… is there any reason we can't put the database configuration etc. in override.config.php? We could then refresh override.config.php on each activation, and it should be enough? If we have a way to couple it with something that automatically runs install iff the database is not ready yet then the setup would actually be… almost perfect?

After having a deeper look at the sources (`nextcloud/server` at github, d3332f516ff2b773b75d7269aac8adecb16ea512 (6 commits ahead of v16.0.0RC1)) I guess that this *should* be possible (I didn't test it yet though).

Configs will be loaded from `/var/lib/nextcloud/config` using PHP's [glob](https://www.php.net/manual/en/function.glob.php) function[1] while *all* files ending with `config.php` will be taken into account. Hence `override.config.php` works as all config arrays will be merged together. This config will be loaded at `lib/base.php`[2] and is available as `OC::$config` which is then used in the DI container[3].

If I understand the code correctly, I assume that it should be possible to render all config options in `/var/lib/nextcloud/config/override.config.php` as config files found by glob will override values from `config.php`[4].

[1] [`Config::readData`](https://github.com/nextcloud/server/blob/d3332f516ff2b773b75d7269aac8adecb16ea512/lib/private/Config.php#L191)
[2] [`OC::initPaths`](https://github.com/nextcloud/server/blob/d3332f516ff2b773b75d7269aac8adecb16ea512/lib/base.php#L140)
[3] [`OC\Server`](https://github.com/nextcloud/server/blob/d3332f516ff2b773b75d7269aac8adecb16ea512/lib/private/Server.php#L180)
[4] https://github.com/nextcloud/server/blob/d3332f516ff2b773b75d7269aac8adecb16ea512/lib/private/Config.php#L194
