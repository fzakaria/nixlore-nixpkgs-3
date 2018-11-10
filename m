From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-manager: allow executable background
Date: Sat, 10 Nov 2018 14:02:09 +0000
Message-ID: <49492.c437585973@nixpkgs.nixlore.dev>
In-Reply-To: <49492@nixpkgs.nixlore.dev>
References: <49492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49492#issuecomment-437585973
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was extremely confusing when I started using NixOS. I tried running `nitrogen --restore` in `services.xserver.windowManager.i3.extraSessionCommands`, but as the display-manager script has the wallpaper logic appended to it, it overrides whatever I tried to do.

This entire section seems very wrong to me, but this PR proposes one possible workaround. I'd much rather remove all wallpaper logic from here, honestly. But this won't break people's configs.
