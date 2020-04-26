From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Sun, 26 Apr 2020 16:29:17 +0000
Message-ID: <85026.c619580398@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-619580398
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need build php-unit extensions with php-unit package:
```
+  phpUnitExtensions = php74UnitExtensions;
+  php72UnitExtensions = recurseIntoAttrs php72-unit.extensions;
+  php73UnitExtensions = recurseIntoAttrs php73-unit.extensions;
+  php74UnitExtensions = recurseIntoAttrs php74-unit.extensions;
```
Package `php` builded with extensions and `./result/lib/custom-php.ini`. Need build php-unit with `./result/lib/custom-php.ini` and extensions.
