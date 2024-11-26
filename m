From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Tue, 26 Nov 2024 15:57:37 +0000
Message-ID: <3702.c2501239721@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-2501239721
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, user-space timers work as expected even on servers. I am using `  users.users.USERNAME.linger = true;`.

If you are using impermanence, you may want to persist
      "/var/lib/systemd/linger"
      "/var/lib/systemd/timers"

If you are using Home Manager, you may want to have a look at `systemd.user.startServices`.
