From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce service: add noDesktop option
Date: Wed, 27 Apr 2016 22:53:34 +0000
Message-ID: <15024.c215256036@nixpkgs.nixlore.dev>
In-Reply-To: <15024@nixpkgs.nixlore.dev>
References: <15024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15024#issuecomment-215256036
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The system-wide config seems to end-up at `/run/current-system/sw/etc/xdg/xfce4/xfconf/xfce-perchannel-xml/`.

```
$ readlink /run/current-system/sw/etc/xdg/xfce4/xfconf/xfce-perchannel-xml/xfce4-session.xml
/nix/store/m9kjyrbwrd5fvbdxmjk7lzfy5yq5703j-xfce4-session-4.12.1/etc/xdg/xfce4/xfconf/xfce-perchannel-xml/xfce4-session.xml
```

So the `xfce4-session` package is responsible for this configuration file's defaults.
