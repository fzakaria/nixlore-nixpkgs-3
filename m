From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: xserver.displayManager: use slim for automatic logins
Date: Thu, 16 May 2019 19:33:15 +0000
Message-ID: <46396.c493202542@nixpkgs.nixlore.dev>
In-Reply-To: <46396@nixpkgs.nixlore.dev>
References: <46396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46396#issuecomment-493202542
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I have verified that `slim` behaves exactly as I mentioned in my comment above, which is the behavior I would expect and prevents the infinite start-fail loop in case the desktop manager keeps crashing at startup.

To check this behavior, I have performed a bunch of `pkill -9 kodi-x11` in a row (`kodi-x11` is the process name of the desktop manager I am using) on a machine with this PR, and I confirm that `systemd` stopped restarting the `display-manager` service (i.e. the X server) after I killed kodi 3 times in less than one minute.

Note that `systemd` already does this by default, but the "stop restarting" behavior is also explicitly fine-tuned here:
https://github.com/NixOS/nixpkgs/blob/3223534f89a3be5e539e329b3b7a5bc3593a94e8/nixos/modules/services/x11/xserver.nix#L684-L687

To be clear, note that `lightdm` currently does not behave like this -- instead, if the desktop manager crashes `lightdm` will simply go back to a login screen even though auto-login is enabled, which is not the behavior I would expect (principle of least surprise?).

So to summarize, IMHO I think this PR fixes a bunch of issues with auto-login and I think it should either be merged or `lightdm` should be fixed accordingly.
