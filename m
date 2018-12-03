From: "jccleaver" <jccleaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: make time-sync.target block until initial adjustment with all NTP daemons
Date: Mon, 03 Dec 2018 22:15:13 +0000
Message-ID: <51338.c443891019@nixpkgs.nixlore.dev>
In-Reply-To: <51338@nixpkgs.nixlore.dev>
References: <51338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51338#issuecomment-443891019
X-GitHub-Login: jccleaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The basic concept of "do large scale time sync at boot before engaging ntp for skew" makes sense and is how things work in (pre-systemd) EL6 still. If you enable both ntpdate (gross adjustment, one-time hit) and ntp (ntpd), the former occurs first via basic sysvinit ordering.
