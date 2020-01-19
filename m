From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasher: init at 2018-04-03
Date: Sun, 19 Jan 2020 22:01:04 +0000
Message-ID: <78051.rc368326329@nixpkgs.nixlore.dev>
In-Reply-To: <78051.patch.5d97285d4788@nixpkgs.nixlore.dev>
References: <78051@nixpkgs.nixlore.dev> <78051.patch.5d97285d4788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78051#discussion_r368326329
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/at-spi2-core.nix b/nixos/modules/services/desktops/gnome3/at-spi2-core.nix
> @@ -18,6 +18,9 @@ with lib;
>          description = ''
>            Whether to enable at-spi2-core, a service for the Assistive Technologies
>            available on the GNOME platform.
> +
> +          Enable this if you get the error or warning
> +          <literal>The name org.a11y.Bus was not provided by any .service files</literal>.

I don't think we should add these. We more need a mechanism to check if you're missing a certain dbus interface.
