From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-slack: Init at 2019-08-18
Date: Sun, 15 Sep 2019 17:14:41 +0000
Message-ID: <68850.rc324472563@nixpkgs.nixlore.dev>
In-Reply-To: <68850.rc324469278@nixpkgs.nixlore.dev>
References: <68850@nixpkgs.nixlore.dev> <68850.rc324469278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68850#discussion_r324472563
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  PKG_CONFIG_PURPLE_PLUGINDIR = "${placeholder "out"}/lib/purple-2";
> +  PKG_CONFIG_PURPLE_DATAROOTDIR = "${placeholder "out"}/share";
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/dylex/slack-libpurple;
> +    description = "Slack plugin for Pidgin";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;

https://github.com/dylex/slack-libpurple/blob/master/COPYING ? States GPLv2
