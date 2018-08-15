From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedesktop modules: init
Date: Wed, 15 Aug 2018 11:06:25 +0000
Message-ID: <45058.rc210236312@nixpkgs.nixlore.dev>
In-Reply-To: <45058.rc210233472@nixpkgs.nixlore.dev>
References: <45058@nixpkgs.nixlore.dev> <45058.rc210233472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45058#discussion_r210236312
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -107,12 +107,8 @@ in
>          "/etc/gtk-3.0"
>          "/lib" # FIXME: remove and update debug-info.nix
>          "/sbin"
> -        "/share/applications"
> -        "/share/desktop-directories"
> +        "/share"

Hm, I think I was confused by the need for `/etc/xdg` but not `/share` - I think you're right that it will do the right thing because we typically include subdirectories of `/share` explicitly.
