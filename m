From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Sat, 18 Apr 2020 12:38:31 +0000
Message-ID: <82753.rc410692704@nixpkgs.nixlore.dev>
In-Reply-To: <82753.rc406805066@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.rc406805066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r410692704
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/engelsystem.nix b/nixos/modules/services/web-apps/engelsystem.nix
> @@ -0,0 +1,159 @@
> [...]
> +    systemd.services."phpfpm-engelsystem".after = [ "engelsystem-migrate.service" ];
> +
> +    users.users.engelsystem = {
> +      isSystemUser = true;
> +      createHome = true;
> +      home = "/var/lib/engelsystem/storage";
> +      group = "engelsystem";
> +      extraGroups = [ "mysql" ];

didn't saw that the socket is world read/writable
