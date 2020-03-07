From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: phpfpm.pools.<name>.socket path not clear
Date: Sat, 07 Mar 2020 11:41:58 +0000
Message-ID: <81908.c596079519@nixpkgs.nixlore.dev>
In-Reply-To: <81908@nixpkgs.nixlore.dev>
References: <81908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81908#issuecomment-596079519
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The point of the option is that you don't need to find out, just reference it.

Sure, that works in `configuration.nix` but i have that path explicitely in my webserver config which is next to the content, e.g. `/var/www/piwik/web/Caddyfile`.

For reference:

The path is actually as i set it before: `/run/phpfpm/<name>.sock`

https://github.com/NixOS/nixpkgs/blob/7b8fb5c06cc28a9ed2bbe605de44570ad6c8fecc/nixos/modules/services/web-servers/phpfpm/default.nix#L138

So i can just remove the `listen` option from my `configuration.nix`.
