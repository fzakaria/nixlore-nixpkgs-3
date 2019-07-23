From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs run via systemd [user] services see substantially different environment
Date: Tue, 23 Jul 2019 12:09:38 +0000
Message-ID: <7329.c514182400@nixpkgs.nixlore.dev>
In-Reply-To: <7329@nixpkgs.nixlore.dev>
References: <7329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7329#issuecomment-514182400
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd user env is still incomplete. For example, it's missing `XDG_SEAT_PATH` which is needed for switching users in lightdm (`dm-tool lock`).
Is there a reason we're not importing the whole environment [in xsession](https://github.com/NixOS/nixpkgs/blob/8403187566b22cafea490703b1ff4ca97e143ce3/nixos/modules/services/x11/display-managers/default.nix#L79)?
Should I add `XDG_SEAT_PATH` to the list of imported vars?
