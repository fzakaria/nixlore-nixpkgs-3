From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdadm services are missing
Date: Sun, 03 Nov 2019 03:19:18 +0000
Message-ID: <31840.c549101484@nixpkgs.nixlore.dev>
In-Reply-To: <31840@nixpkgs.nixlore.dev>
References: <31840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31840#issuecomment-549101484
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOS uses upstream mdadm systemd services since version 19.09. Closing.

Looks like there is some problem with that, it doesn't actually work because the systemd units were just copied from upstream `mdadm` and they refer to `/usr/lib` paths that don't exist on NixOS: #72394
