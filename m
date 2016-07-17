From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] isso: module & init at 0.9.10 WIP
Date: Sun, 17 Jul 2016 14:46:01 +0000
Message-ID: <13587.c233185450@nixpkgs.nixlore.dev>
In-Reply-To: <13587@nixpkgs.nixlore.dev>
References: <13587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13587#issuecomment-233185450
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch yes.

![bildschirmfoto 2016-07-17 um 16 42 59](https://cloud.githubusercontent.com/assets/91113/16901236/d815aef6-4c3d-11e6-8213-e1173d5ea38c.png)

(only some Umlauts are broken in issos interface)

After a restart are the comments gone, also every second restart fails.

```
[root@binary:~]# systemctl status container@isso.service
● container@isso.service - Container 'isso'
   Loaded: loaded (/nix/store/wssay3nkwsbqw7vr5w4dhgh9bldhzy23-unit-container-.service/container@.service; bad; vendor preset: enabled)
   Active: inactive (dead)

Jul 17 16:55:42 binary systemd[1]: container@isso.service: Main process exited, code=exited, status=1/FAILURE
Jul 17 16:55:42 binary container isso[16360]: cat: /run/containers/isso.pid: No such file or directory
Jul 17 16:55:42 binary systemd[1]: container@isso.service: Control process exited, code=exited status=1
Jul 17 16:55:42 binary systemd[1]: Failed to start Container 'isso'.
Jul 17 16:55:42 binary systemd[1]: container@isso.service: Unit entered failed state.
Jul 17 16:55:42 binary systemd[1]: container@isso.service: Failed with result 'exit-code'.
Jul 17 16:55:42 binary systemd[1]: container@isso.service: Service hold-off time over, scheduling restart.
Jul 17 16:55:42 binary systemd[1]: Stopped Container 'isso'.
Jul 17 16:55:42 binary systemd[1]: container@isso.service: Start request repeated too quickly.
Jul 17 16:55:42 binary systemd[1]: Failed to start Container 'isso'.
```
