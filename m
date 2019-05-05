From: "pukkamustard" <pukkamustard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: init at 1.0.0
Date: Sun, 05 May 2019 09:27:30 +0000
Message-ID: <56430.rc281012772@nixpkgs.nixlore.dev>
In-Reply-To: <56430.rc280992195@nixpkgs.nixlore.dev>
References: <56430@nixpkgs.nixlore.dev> <56430.rc280992195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56430#discussion_r281012772
X-GitHub-Login: pukkamustard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/guix.nix b/nixos/modules/services/development/guix.nix
> @@ -0,0 +1,118 @@
> [...]
> +    systemd.services.guix-daemon = {
> +      enable = true;
> +      description = "Build daemon for GNU Guix";
> +      serviceConfig = {
> +        ExecStart="/var/guix/profiles/per-user/root/current-guix/bin/guix-daemon --build-users-group=guixbuild";
> +        Environment="GUIX_LOCPATH=/var/guix/profiles/per-user/root/guix-profile/lib/locale";
> +        RemainAfterExit="yes";
> +        StandardOutput="syslog";

No particular reason. I used configurations from the upstream Guix template (https://git.savannah.gnu.org/cgit/guix.git/tree/etc/guix-daemon.service.in).

Maybe it is good to not force it. There is a NixOS options `services.journald.forwardToSyslog`. I don't know exactly what this options does but by not forcing stuff here we might prevent unintended things happening when the option is set manually.

I removed the entry `StandardOutput` and `StandardError`.
