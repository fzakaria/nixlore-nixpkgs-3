From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baobab: fix missing dconf module
Date: Tue, 04 Apr 2017 11:26:01 +0000
Message-ID: <24617.c291471701@nixpkgs.nixlore.dev>
In-Reply-To: <24617@nixpkgs.nixlore.dev>
References: <24617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24617#issuecomment-291471701
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dconf` is not needed when `wrapGAppsHook` is used: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L328

BTW, `gsettings_desktop_schemas` are _not_ usually needed -- they contain only GNOME3-specific schemas which most applications do not need. Most of the time only schemas from `gtk3` are needed so the problem is that application is not wrapped with `wrapGAppsHook`.

EDIT: we have a lot of unneeded `gsettings_desktop_schemas` usage in nixpkgs because of misleading error message "No GSettings schemas found".
