From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lvm2: systemd fixes and update
Date: Tue, 02 Jun 2020 16:14:22 +0000
Message-ID: <88565.c637657534@nixpkgs.nixlore.dev>
In-Reply-To: <88565@nixpkgs.nixlore.dev>
References: <88565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88565#issuecomment-637657534
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem isn't only `liblvm2cmd` though. The problem is also that `libdevmapper-event.so` depends on `bin` when `dmeventd` is enabled and `dmeventd`, `lvm` and `dmsetup` depend on `libdevmapper-event.so`.
