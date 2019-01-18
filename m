From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib.setupHook: fix gsettings-schemas location
Date: Fri, 18 Jan 2019 02:54:46 +0000
Message-ID: <54130.c455410003@nixpkgs.nixlore.dev>
In-Reply-To: <54130@nixpkgs.nixlore.dev>
References: <54130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54130#issuecomment-455410003
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested building `networkmanagerapplet` on staging and there's an issue.

We depend on `libappindicator-gtk3` which needs `pygtk` and it's broken with
```
checking whether to enable threading in pygtk... yes
checking for pkg-config... no
checking for GLIB - version >= 2.8.0... no
*** A new enough version of pkg-config was not found.
*** See http://www.freedesktop.org/software/pkgconfig/
configure: error: gobject is required to build pygtk?
```

I recall there was some patches to remove python from here.
