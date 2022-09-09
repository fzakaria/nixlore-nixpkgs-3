From: "laech" <laech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cursor is too tiny on HiDPI displays
Date: Fri, 09 Sep 2022 23:08:46 +0000
Message-ID: <34603.c1242546619@nixpkgs.nixlore.dev>
In-Reply-To: <34603@nixpkgs.nixlore.dev>
References: <34603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34603#issuecomment-1242546619
X-GitHub-Login: laech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using Nix on Fedora and was also experiencing this problem, what solves it for me was to set the `XCURSOR_PATH` environment variable (it was not defined on my system). Either set and export it in your profile or set it when you launch any Nix apps.

To try it:
```sh
XCURSOR_PATH=$HOME/.local/share/icons:$HOME/.nix-profile/share/icons:/usr/share/icons ~/.nix-profile/bin/<your app>
```
This solves the tiny cursors for me (including Electron apps) and make the apps use the host's cursor theme.
