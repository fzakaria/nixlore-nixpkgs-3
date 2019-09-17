From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Introduce environment.profileRelativeSessionVariables
Date: Tue, 17 Sep 2019 12:43:16 +0000
Message-ID: <68492.rc325144022@nixpkgs.nixlore.dev>
In-Reply-To: <68492.rc325132870@nixpkgs.nixlore.dev>
References: <68492@nixpkgs.nixlore.dev> <68492.rc325132870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68492#discussion_r325144022
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -142,8 +142,6 @@ in
>            GDM_X_SERVER_EXTRA_ARGS = toString
>              (filter (arg: arg != "-terminate") cfg.xserverArgs);
>            XDG_DATA_DIRS = "${cfg.session.desktops}/share/";

I don't think `session.desktops` is going to be installed/linked.
