From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Tue, 22 Mar 2016 21:21:45 +0000
Message-ID: <7701.c200035514@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-200035514
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone else observed that CUPS does not start on this branch? The `cups.service` file appears to be malformed:

```
[Unit]
After=network.target
Wants=network.target

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/fqajh1kxd264z8z6ck4b4f8zndwflhm0-glibc-locales-2.23/lib/locale/locale-archive"
Environment="PATH=/nix/store/9qw4c0r2qslmrkzajrdxrk8m4xz6kbyi-cups-2.1.3-dev/bin:/nix/store/kiy7w2zwphzvv2nyy5qj09vwcx5h7pkc-coreutils-8.25/bin:/nix/store/ncr3r5jhg0gpnby83a1fy7f0inv4p6yq-findutils-4.4.2/bin:/nix/store/dp7dpkfw46jfshfkasgfl4c0djp4l99a-gnugrep-2.22/bin:/nix/store/3i1h2jlnqi3hsykhsb047yz4sz1kdsaj-gnused-4.2.2/bin:/nix/store/1ra67fvz2s9m3zvniqrkbrynnw7jyg62-systemd-229/bin:/nix/store/9qw4c0r2qslmrkzajrdxrk8m4xz6kbyi-cups-2.1.3-dev/sbin:/nix/store/kiy7w2zwphzvv2nyy5qj09vwcx5h7pkc-coreutils-8.25/sbin:/nix/store/ncr3r5jhg0gpnby83a1fy7f0inv4p6yq-findutils-4.4.2/sbin:/nix/store/dp7dpkfw46jfshfkasgfl4c0djp4l99a-gnugrep-2.22/sbin:/nix/store/3i1h2jlnqi3hsykhsb047yz4sz1kdsaj-gnused-4.2.2/sbin:/nix/store/1ra67fvz2s9m3zvniqrkbrynnw7jyg62-systemd-229/sbin"
Environment="TZDIR=/nix/store/0hk2gqnf1vclh6va3h29k3hzdrda710w-tzdata-2015g/share/zoneinfo"



ExecStartPre=/nix/store/yrkxsykc73irs29j6hz7mp7r1rjibgzw-unit-script/bin/cups-pre-start
```

Notice there is no `ExecStart` field!

EDIT: Actually, this `cups.service` file is OK because we are using socket activation. That doesn't explain why this works in master but not here.
