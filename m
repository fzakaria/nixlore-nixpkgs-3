From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: warn if new release is out
Date: Mon, 11 Nov 2024 00:38:15 +0000
Message-ID: <20182.c2467022883@nixpkgs.nixlore.dev>
In-Reply-To: <20182@nixpkgs.nixlore.dev>
References: <20182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20182#issuecomment-2467022883
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just today someone found out that they've been using 23.11 for almost the entire 24.05 release cycle:

https://fosstodon.org/@adingbatponder/113460535537017198

In that thread I propose to utilise desktop notifications to notify users of the new release. I propose to limit that to sessions where we can expect to have a notification daemon (i.e. GNOME, KDE) though.

Thinking about the implementation, this notification should pop up on every session login. It should inform the user that their release is out of date and urge them to update in order to stay secure. It should then point them at the release notes which in turn tell them how to update to a newer release and of course all the breaking changes and whatnot. It'd be great if clicking the notification could automatically open the release announcement in a browser.  
It should also tell the user how to turn the warning off because there are legitimate use-cases for running an old NixOS without being nagged to update all the time eventhough we of course don't support that.

What we could also look into for server systems would be to add an SSH MOTD with the same message via `services.openssh.banner`.

Users who DIY their desktop won't be notified here, so it's not a perfect solution but I also think they're the least likely to need this sort of nudge.

This module would be enabled on the stable channel when the next release is officially out by the outgoing release manager as a sort of last act.
