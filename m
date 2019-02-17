From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotifyd: init at 0.2.4
Date: Sun, 17 Feb 2019 02:34:55 +0000
Message-ID: <55923.rc257485315@nixpkgs.nixlore.dev>
In-Reply-To: <55923.patch.0f34725ef1d3@nixpkgs.nixlore.dev>
References: <55923@nixpkgs.nixlore.dev> <55923.patch.0f34725ef1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55923#discussion_r257485315
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -0,0 +1,56 @@
> [...]
> +        Restart = "always";
> +        RestartSec = 12;
> +        User = "spotifyd";
> +      };
> +    };
> +
> +    users = {
> +      users.spotifyd = {

You probably should use systemd's [`DynamicUser`](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#DynamicUser=) and probably [`StateDirectory`](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectory=) as well.
