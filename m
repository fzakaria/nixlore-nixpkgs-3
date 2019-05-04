From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: init at 1.0.0
Date: Sat, 04 May 2019 19:01:30 +0000
Message-ID: <56430.rc280992195@nixpkgs.nixlore.dev>
In-Reply-To: <56430.patch.2958a38470cb@nixpkgs.nixlore.dev>
References: <56430@nixpkgs.nixlore.dev> <56430.patch.2958a38470cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56430#discussion_r280992195
X-GitHub-Login: JohnAZoidberg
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

From `systemd.exec(5)`

> Note that the journal daemon is usually configured to forward everything it receives to syslog anyway, in which case this option is no different from journal [the default]

Is there a particular reason why you want to force syslog?
