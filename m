From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Fri, 05 Jun 2020 21:54:34 +0000
Message-ID: <88577.rc436180948@nixpkgs.nixlore.dev>
In-Reply-To: <88577.rc436124722@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.rc436124722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r436180948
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

From a quick look at the code only 2/5 commands (area and screen) should work on other compositors: https://github.com/swaywm/sway/blob/master/contrib/grimshot#L112
So I doubt I'll make sense outside of Sway (especially since both cases are already covered by grim+slurp).

@Mic92 do you have an opinion on the alias? I find this a bit tricky since `grimshot` is part of the Sway repo (in `contrib/`) and not a stand-alone package. See https://github.com/NixOS/nixpkgs/issues/87979.
