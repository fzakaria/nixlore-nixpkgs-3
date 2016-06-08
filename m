From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The hydra module in Nixpkgs doesn't honor the "port" option
Date: Wed, 08 Jun 2016 21:14:58 +0000
Message-ID: <16074.c224730250@nixpkgs.nixlore.dev>
In-Reply-To: <16074@nixpkgs.nixlore.dev>
References: <16074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16074#issuecomment-224730250
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[Unit]
After=hydra-init.service
Requires=hydra-init.service

[Service]
Environment="COLUMNS=80"
Environment="HYDRA_CONFIG=/var/lib/hydra/hydra.conf"
Environment="HYDRA_DATA=/var/lib/hydra"
Environment="HYDRA_DBI=dbi:Pg:dbname=hydra;user=hydra;"
Environment="HYDRA_TRACKER="
Environment="LOCALE_ARCHIVE=/nix/store/kn6aljmxnifxa6q1arhbpdy7dw19pghw-glibc-locales-2.23/lib/locale/locale-archive"
Environment="NIX_REMOTE=daemon"
Environment="NIX_REMOTE_SYSTEMS=/etc/nix/machines"
Environment="PATH=/nix/store/iawkwcizv0b10q41k3f0pr1ggdx7v8rg-coreutils-8.25/bin:/nix/store/kjfz70ng7lsln6a0czccmdhm0s88fsxw-findutils-4.6.0/bin:/nix/store/phlj8c4bl0bgijm287lbv7sizb4z0dfk-gnugrep-2.25/bin:/nix/store/9xq9cj2dcvdmmm6nxi0xyz3v8v0x1l1v-gnused-4.2.2/bin:/nix/store/3k7lx2fx36jfpwwih0i3pdsmsqnbr9cg-systemd-230/bin:/nix/store/iawkwcizv0b10q41k3f0pr1ggdx7v8rg-coreutils-8.25/sbin:/nix/store/kjfz70ng7lsln6a0czccmdhm0s88fsxw-findutils-4.6.0/sbin:/nix/store/phlj8c4bl0bgijm287lbv7sizb4z0dfk-gnugrep-2.25/sbin:/nix/store/9xq9cj2dcvdmmm6nxi0xyz3v8v0x1l1v-gnused-4.2.2/sbin:/nix/store/3k7lx2fx36jfpwwih0i3pdsmsqnbr9cg-systemd-230/sbin"
Environment="PGPASSFILE=/var/lib/hydra/pgpass-www"
Environment="SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt"
Environment="TZDIR=/nix/store/c924jsm0xyir2d9szpdnxl3cn71vbhyl-tzdata-2016d/share/zoneinfo"

ExecStart=@/nix/store/bm0fqbnjh3i2i71z017qlhc1akpzixz5-hydra-2016-04-15/bin/hydra-server hydra-server -f -h '*' -p 8080 --max_spare_servers 5 --max_servers 25 --max_requests 100 
PermissionsStartOnly=true
Restart=always
User=hydra-www
```
