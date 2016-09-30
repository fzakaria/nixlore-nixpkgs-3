From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logToJournal breaks when journald is stopped and started
Date: Fri, 30 Sep 2016 12:53:26 +0000
Message-ID: <16096.c250736853@nixpkgs.nixlore.dev>
In-Reply-To: <16096@nixpkgs.nixlore.dev>
References: <16096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16096#issuecomment-250736853
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've experimented more, thinking to fix this before a release. I see two ways:
1. Conservative: `services.xserver.displayManager.logToJournal = false`.
2. Better but can have issues: `systemd.services.systemd-journald.restartIfChanged = false`.

@edolstra , what do you think? I'll go the first way if it's not agreed the second is okay -- cc @domenkozar  (ping me before a release to push the patch, please).
