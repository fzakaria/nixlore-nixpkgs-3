From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 03:39:38 +0000
Message-ID: <48637.rc248530274@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248523515@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248523515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248530274
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/desktop/wingpanel-indicators/datetime/default.nix b/pkgs/desktops/elementary/desktop/wingpanel-indicators/datetime/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    libsoup
> +    wingpanel
> +  ];
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./calendar-exec.patch;
> +      exec = "${elementary-calendar}/bin/io.elementary.calendar";

?
```suggestion
      elementary-calendar = "${elementary-calendar}/bin/io.elementary.calendar";
```
