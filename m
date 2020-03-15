From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce4-12: remove alias
Date: Sun, 15 Mar 2020 11:04:54 +0000
Message-ID: <82614.rc392662890@nixpkgs.nixlore.dev>
In-Reply-To: <82614.patch.175f9ef4f884@nixpkgs.nixlore.dev>
References: <82614@nixpkgs.nixlore.dev> <82614.patch.175f9ef4f884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82614#discussion_r392662890
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -497,7 +497,7 @@ mapAliases ({
>    morituri = whipper; # added 2018-09-13
>    xfceUnstable = xfce4-14; # added 2019-09-17
>    xfce4-14 = xfce;
> -  xfce4-12 = xfce;
> +  xfce4-12 = throw "xfce4-12 has been replaced by xfce4-14"; # added 2020-03-14

IMO the throw can help people know by what to replace `xfce4-12`, so we can only gain a small bit of user-friendliness by having it -- though not much, and I guess we can remove it soon(tm) in unstable, when most people will have made the change. And hopefully no one will think that `xfce4-14` actually contains the 4.12 version of xfce :smile:
