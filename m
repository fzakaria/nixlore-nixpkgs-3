From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird U2F support doesn't work
Date: Tue, 19 May 2020 08:58:13 +0000
Message-ID: <87642.c630685897@nixpkgs.nixlore.dev>
In-Reply-To: <87642@nixpkgs.nixlore.dev>
References: <87642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87642#issuecomment-630685897
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite a few packages that mention libudev symlink it in the `installPhase` or they have a patch that adds a flag that lets you point at it

`ln -s ${systemd.lib}/lib/libudev.so.1 $out/lib/libudev.so.0`
`''-DNIXPKGS_LIBUDEV="${getLib systemd}/lib/libudev"'';`
