From: "firestack" <firestack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck and mount systemd units fail on multidevice bcachefs filesystem
Date: Sun, 15 May 2022 10:37:54 +0000
Message-ID: <72970.c1126905666@nixpkgs.nixlore.dev>
In-Reply-To: <72970@nixpkgs.nixlore.dev>
References: <72970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72970#issuecomment-1126905666
X-GitHub-Login: firestack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Slabity Are you having any other issues than just timeout on load? from your comment and log message it doesn't seem like your unit is having trouble with the device string but rather timing out due to having to walk the full journal, Have you tried adding `x-systemd.device-timeout=`? I've got mine set to `2min` (for worse case after improper shutdown) for a 12TB array.
