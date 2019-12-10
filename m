From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Support socket activated session dbus
Date: Tue, 10 Dec 2019 21:50:42 +0000
Message-ID: <67942.c564275008@nixpkgs.nixlore.dev>
In-Reply-To: <67942@nixpkgs.nixlore.dev>
References: <67942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942#issuecomment-564275008
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build a simple VirtualBox image with this stdenv but ran into some weird dbus issue, `DBUS_SESSION_BUS_ADDRESS` seemingly got set somehow before the X session got started so
```sh
if test -z "$DBUS_SESSION_BUS_ADDRESS"; then
  exec ${pkgs.dbus.dbus-launch} --exit-with-session "$0" "$@"
fi
```
never entered the `if` statement. Not sure if this issue is related to the patch. I'll try to dig into it when I have some spare time.
