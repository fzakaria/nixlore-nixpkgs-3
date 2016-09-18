From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns: init at 4.0.1
Date: Sun, 18 Sep 2016 11:10:22 +0000
Message-ID: <18718.rc79303449@nixpkgs.nixlore.dev>
In-Reply-To: <18718.patch.b0a1c0b343a0@nixpkgs.nixlore.dev>
References: <18718@nixpkgs.nixlore.dev> <18718.patch.b0a1c0b343a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18718#discussion_r79303449
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/powerdns.nix b/nixos/modules/services/networking/powerdns.nix
> @@ -0,0 +1,65 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      after = ["network.target" "mysql.service" "postgresql.service" "openldap.service"];
> +
> +      preStart = ''
> +        mkdir -p /var/lib/powerdns/
> +        # powerdns creates control socket after chroot
> +        # this way pdns_control can find the control socket
> +        ln -sTf /var/lib/powerdns/pdns.controlsocket /var/run/pdns.controlsocket

Imho it would be better to pass `--with-socketdir` to configure so we don't need to symlink (the symlink will not be cleaned up automatically..)
