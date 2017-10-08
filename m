From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] biboumi: init at 6.1
Date: Sun, 08 Oct 2017 10:22:23 +0000
Message-ID: <30193.c334996785@nixpkgs.nixlore.dev>
In-Reply-To: <30193@nixpkgs.nixlore.dev>
References: <30193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30193#issuecomment-334996785
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only a minor thing: `/bin/kill` can be replaced here by `${pkgs.procps}/bin/kill`

```console
$ cat lib/systemd/system/biboumi.service
[Unit]
Description=Biboumi, XMPP to IRC gateway
Documentation=man:biboumi(1) https://biboumi.louiz.org
After=network.target
[Service]
Type=notify
ExecStart=/nix/store/8gk42zf0pd2k3p6xbd1yfglv2jqrfl4z-biboumi-6.1/bin/biboumi /nix/store/8gk42zf0pd2k3p6xbd1yfglv2jqrfl4z-biboumi-6.1/etc/biboumi/biboumi.cfg
ExecReload=/bin/kill -s USR1 $MAINPID
WatchdogSec=20
Restart=always
User=nobody
Group=nobody
[Install]
WantedBy=multi-user.target
```

This service could be also changed to use the new `DynamicUser`, but this could actually proposed to upstream.
