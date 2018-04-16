From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitweb: add gitwebTheme option
Date: Mon, 16 Apr 2018 21:55:25 +0000
Message-ID: <38918.rc181897682@nixpkgs.nixlore.dev>
In-Reply-To: <38918.patch.9029ed933c69@nixpkgs.nixlore.dev>
References: <38918@nixpkgs.nixlore.dev> <38918.patch.9029ed933c69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38918#discussion_r181897682
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/lighttpd/gitweb.nix b/nixos/modules/services/web-servers/lighttpd/gitweb.nix
> @@ -34,8 +34,8 @@ in
>                "^/gitweb$" => "/gitweb/"
>            )
>            alias.url = (
> -              "/gitweb/static/" => "${pkgs.git}/share/gitweb/static/",
> -              "/gitweb/"        => "${pkgs.git}/share/gitweb/gitweb.cgi"
> +              "/gitweb/static/" => "${cfg.package}/static/",
> +              "/gitweb/"        => "${cfg.package}/gitweb.cgi"

Here you would use `package` instead of `cfg.package`.
