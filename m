From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker: update to version 1.0.1
Date: Sun, 22 Jun 2014 16:25:27 +0000
Message-ID: <3028.c46785508@nixpkgs.nixlore.dev>
In-Reply-To: <3028@nixpkgs.nixlore.dev>
References: <3028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3028#issuecomment-46785508
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't you think it's reasonable to install socket-activated docker units? I.e:

```
install -Dm644 ./contrib/init/systemd/socket-activation/docker.socket $out/etc/systemd/system/docker.socket
install -Dm644 ./contrib/init/systemd/socket-activation/docker.service $out/etc/systemd/system/docker.service

```
