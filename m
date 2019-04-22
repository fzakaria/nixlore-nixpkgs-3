From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-dock: init at 4.9.8
Date: Mon, 22 Apr 2019 01:29:13 +0000
Message-ID: <59244.c485298791@nixpkgs.nixlore.dev>
In-Reply-To: <59244@nixpkgs.nixlore.dev>
References: <59244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59244#issuecomment-485298791
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a wrapper, we probably should package a plugin to test it.

There's a hardcoded path at `share/polkit-1/actions/com.deepin.dde.dock.overlay.policy`
```
<annotate key="org.freedesktop.policykit.exec.path">/usr/sbin/overlayroot-disable</annotate>
<annotate key="org.freedesktop.policykit.exec.path">/sbin/overlayroot-disable</annotate>
```
Don't know what that's about.
