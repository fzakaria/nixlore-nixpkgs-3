From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartd module notification emails report "lack of SMART capability"
Date: Tue, 17 Mar 2020 23:56:50 +0000
Message-ID: <82744.c600356619@nixpkgs.nixlore.dev>
In-Reply-To: <82744@nixpkgs.nixlore.dev>
References: <82744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82744#issuecomment-600356619
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the value of `$SMARTD_DEVICETYPE` is sometimes wrong: the smartd log contains `Device: /dev/sdd, type changed from 'scsi' to 'sat'`, but `$SMARTD_DEVICETYPE` is set to `scsi` instead of `sat` in the notification script, which leads to the incorrect status to be reported.

Upstream issue: https://github.com/smartmontools/smartmontools/issues/52
