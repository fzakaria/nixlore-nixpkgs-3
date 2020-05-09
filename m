From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wayfire: init at 0.6.0
Date: Sat, 09 May 2020 09:27:24 +0000
Message-ID: <86606.c626136403@nixpkgs.nixlore.dev>
In-Reply-To: <86606@nixpkgs.nixlore.dev>
References: <86606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86606#issuecomment-626136403
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, on running this standalone I lost the icons on wcm. Maybe `wrapGAppsHook` is necessary?

Also: We should look at adding some facility for launching `dbus` to the package. Otherwise things like the gnome pinentry won't work.
 ATM I'm using this alias in my shell rc, however that is not such a nice solution:
```
alias wayfire='[ -z "$DBUS_SESSION_BUS_ADDRESS" ] && export `dbus-launch`; MESA_LOADER_DRIVER_OVERRIDE=i965 wayfire'
```

ping @alyssais
