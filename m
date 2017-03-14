From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating GRUB menu [?] takes far longer on 17.09ish (on EC2) than I remember
Date: Tue, 14 Mar 2017 05:24:07 +0000
Message-ID: <23878.c286325396@nixpkgs.nixlore.dev>
In-Reply-To: <23878@nixpkgs.nixlore.dev>
References: <23878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23878#issuecomment-286325396
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, interesting idea! On the same instance I see the following

```
Mar 13 18:59:06 localhost audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=dhparams-init comm="systemd" exe="/nix/store/c5j270pibypikcrsbp3f3mn700plwh1r-systemd-232/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Mar 13 18:59:06 localhost audit[1]: SERVICE_STOP pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=dhparams-init comm="systemd" exe="/nix/store/c5j270pibypikcrsbp3f3mn700plwh1r-systemd-232/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
```

So it's happening before the issue I see. I don't know if `SERVICE_STOP` actually means it's done (seems unlikely that it would complete in 0 time) or if it's a red herring. If it doesn't mean that the process exited, then what you're saying could explain it.
