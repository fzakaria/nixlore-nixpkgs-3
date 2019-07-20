From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sat, 20 Jul 2019 12:06:23 +0000
Message-ID: <60788.c513462048@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-513462048
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as the database goes maybe you can lump all database options under a `database` attribute like many other services do and then eventually take advantage of [this](https://github.com/NixOS/nixpkgs/issues/62073) when it gets done.

FYI there are `services.postgresql.enensureDatabases` and ` services.postgresql.ensureUsers` options in master that will provision a database and database user for you, which combine nicely with a `database.createLocally` option. Take a look at [zabbix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/zabbix-server.nix) in master for an example of working with databases. Bonus points for supporting multiple database types if the application allows it :laughing:
