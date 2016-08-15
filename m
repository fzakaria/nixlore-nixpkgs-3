From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add NixOS modules search logic into libkmod
Date: Mon, 15 Aug 2016 14:09:07 +0000
Message-ID: <17738.c239811032@nixpkgs.nixlore.dev>
In-Reply-To: <17738@nixpkgs.nixlore.dev>
References: <17738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17738#issuecomment-239811032
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a new patch that does just that (renamed the variable to `MODULES_PATH` to have `PATH` in name but this is up to discussion), but I'm not sure now where exactly do we want it set.
1. We want it set for systemd itself in stage-1;
2. We want it set for all sessions;
3. We want it set for several daemons.

I very much don't like duplication of a long magical string `"/run/current-system/kernel-modules/lib/modules:/run/booted-system/kernel-modules/lib/modules"` everywhere. How should I proceed to at least minimize this duplication? Currently everyone sets it by themselves if needed (and inconsistently, too).
