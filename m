From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: devmon as distributed with udevil 0.4.4 is broken
Date: Sun, 10 May 2020 02:11:40 +0000
Message-ID: <35650.c626261796@nixpkgs.nixlore.dev>
In-Reply-To: <35650@nixpkgs.nixlore.dev>
References: <35650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35650#issuecomment-626261796
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. install udevil
2. look at <storepath>/lib/systemd/system/devmon.service
```ini
[Unit]
Description=devmon Service

[Service]
Type=simple
User=%i
# Set DISPLAY for popup dialogs
Environment=DISPLAY=:0
EnvironmentFile=/etc/conf.d/devmon
ExecStart=/usr/bin/devmon $ARGS 

[Install]
WantedBy=multi-user.target
```
