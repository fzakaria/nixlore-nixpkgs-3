From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using upstream desktop session files
Date: Mon, 06 Aug 2018 09:58:57 +0000
Message-ID: <39871.c410655127@nixpkgs.nixlore.dev>
In-Reply-To: <39871@nixpkgs.nixlore.dev>
References: <39871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39871#issuecomment-410655127
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not call the `xsessionWrapper` particularly elegant solution either. I would like to use the `Xsession` provided by GDM in the end.

I guess upstream does not really a way to run different commands per session other than switching on `XDG_CURRENT_DESKTOP` environment variable.

For what is worth, `sessionPath` might actually make sense outside of `GNOME` (e.g. for elementary), so moving it to `/etc/profile` should work. As for `sessionCommands`, I would just add a comment it is not supported for sessions created from `extraSessionFilePackages`.
