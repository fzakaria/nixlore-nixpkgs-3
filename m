From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Fri, 05 Jun 2020 19:36:15 +0000
Message-ID: <88577.rc436124722@nixpkgs.nixlore.dev>
In-Reply-To: <88577.r425571819@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.r425571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r436124722
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -178,6 +178,7 @@ mapAliases ({
>    google-gflags = gflags; # added 2019-07-25
>    googleAuthenticator = google-authenticator; # added 2016-10-16
>    grantlee5 = libsForQt5.grantlee;  # added 2015-12-19
> +  grimshot = sway-contrib.grimshot; # added 2020-05-18

I don't understand why we should add this alias. These are AFAIK usually only used for "backwards compatibility" if we rename packages. It also doesn't really help with discoverability as the search will find and show the other attribute (the only exception would be if a user would try to find grimshot via auto-completion).

IMO we should either add `sway-contrib.*` or `grimshot` (XOR not both). And for me the former makes more sense though I find this a very difficult decision...
