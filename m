From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea startup is broken
Date: Wed, 04 Dec 2019 17:38:05 +0000
Message-ID: <74849.c561758558@nixpkgs.nixlore.dev>
In-Reply-To: <74849@nixpkgs.nixlore.dev>
References: <74849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74849#issuecomment-561758558
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporary fix for someone who using bleeding-edge Gitea:
```
systemd.services.gitea.serviceConfig.SystemCallFilter =
  lib.mkForce "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @raw-io @reboot @resources @setuid @swap";
```
