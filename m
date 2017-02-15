From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd user timers will not start
Date: Wed, 15 Feb 2017 12:27:25 +0000
Message-ID: <22807.c279998080@nixpkgs.nixlore.dev>
In-Reply-To: <22807@nixpkgs.nixlore.dev>
References: <22807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22807#issuecomment-279998080
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the change but I get same error. Here is the generated unit:

```
~ $ systemctl --user cat backup.timer 
# /nix/store/qawfr7isradba1vxii7nn6n1a2fp24hf-unit-backup.timer/backup.timer
[Unit]

[Timer]
OnCalendar=*-*-* 22:00:00
Persistent=true
WakeSystem=true
```
