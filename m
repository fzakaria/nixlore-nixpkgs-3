From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea startup is broken
Date: Wed, 04 Dec 2019 18:34:33 +0000
Message-ID: <74849.c561780339@nixpkgs.nixlore.dev>
In-Reply-To: <74849@nixpkgs.nixlore.dev>
References: <74849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74849#issuecomment-561780339
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Temporary fix for someone who using bleeding-edge Gitea:
> 
> ```
> systemd.services.gitea.serviceConfig.SystemCallFilter =
>   lib.mkForce "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @raw-io @reboot @resources @setuid @swap";
> ```

This doesn't solve the issue for me. I get the following output:

```
Dec 04 19:02:40 schinken systemd[1]: Starting gitea...
Dec 04 19:02:40 schinken systemd[28749]: gitea.service: Failed to apply ambient capabilities (before UID change): Operation not permitted
Dec 04 19:02:40 schinken systemd[28749]: gitea.service: Failed at step CAPABILITIES spawning /nix/store/330jkvmavmdldv4mjab2ms6bs4370p61-unit-script-gitea-pre-start: Operation not permitted
Dec 04 19:02:40 schinken systemd[1]: gitea.service: Control process exited, code=exited, status=218/CAPABILITIES
Dec 04 19:02:40 schinken systemd[1]: gitea.service: Failed with result 'exit-code'.
Dec 04 19:02:40 schinken systemd[1]: Failed to start gitea.
```
