From: "TimoMeijer" <TimoMeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Assert when no window manager nor desktop manager are enabled.
Date: Fri, 04 Dec 2015 12:42:01 +0000
Message-ID: <11064.c161957954@nixpkgs.nixlore.dev>
In-Reply-To: <11064@nixpkgs.nixlore.dev>
References: <11064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11064#issuecomment-161957954
X-GitHub-Login: TimoMeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be no proper way to make this assertion, because:
1. As @lethalman pointed out, the User could have a custom ~/.xsession file that starts their environment, even if no window- or desktopmanager has been enable. This can not be checked during the build, as we can't access the user home to check for this file. This could be overcome by making the ~/.xsession more integrated into our configuration, but that would be a separate issue.
2. The User could change the "systemd.services.display-manager.preStart" option, to change the behaviour of the displayManager entirely. This implies that even if the xserver is enabled, the displayManager doesn't have to be, and thus, the assertion could break an otherwise valid configuration.
