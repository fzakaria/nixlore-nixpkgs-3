From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus-engines.table: fix after update of settings infrastructure
Date: Sat, 01 Jun 2019 10:54:53 +0000
Message-ID: <61978.c497934330@nixpkgs.nixlore.dev>
In-Reply-To: <61978@nixpkgs.nixlore.dev>
References: <61978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61978#issuecomment-497934330
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing I noticed, during the build:

```
/nix/store/mkbq9i2m8qva6s8wnw1c9yjg4zsb86p5-glib-2.60.1-dev/nix-support/setup-hook: line 4: [: /nix/store/airn74yfk0zbb3r9ym10w93inff80rwh-ibus-with-plugins-1.5.20/share/gsettings-schemas/ibus-1.5.20/glib-2.0/schemas: binary operator expected
```

Apparently, there are multiple schema directories:

```ShellSession
$ file /nix/store/airn74yfk0zbb3r9ym10w93inff80rwh-ibus-with-plugins-1.5.20/share/gsettings-schemas/*/glib-2.0/schemas
/nix/store/airn74yfk0zbb3r9ym10w93inff80rwh-ibus-with-plugins-1.5.20/share/gsettings-schemas/ibus-1.5.20/glib-2.0/schemas:       directory
/nix/store/airn74yfk0zbb3r9ym10w93inff80rwh-ibus-with-plugins-1.5.20/share/gsettings-schemas/ibus-table-1.9.21/glib-2.0/schemas: directory
```

Which trips up glib setup hook:

https://github.com/NixOS/nixpkgs/blob/366985e2a742dd6e975eb6499f8fdc0ffed9208c/pkgs/development/libraries/glib/setup-hook.sh#L4
