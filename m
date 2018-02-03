From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate GNOME wayland support
Date: Sat, 03 Feb 2018 21:29:35 +0000
Message-ID: <32806.c362855871@nixpkgs.nixlore.dev>
In-Reply-To: <32806@nixpkgs.nixlore.dev>
References: <32806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32806#issuecomment-362855871
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking through the Fedora `wayland-session` desktop files, they use `Type=Application`.  Currently, your patchset uses `Type=XSession`.

That gets it running, but then crashes due to a dbus service:

```
Feb 04 08:23:21 vcs .gnome-shell-wr[4503]: Error looking up permission: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.impl.portal.PermissionStore was not provided by any .service files
```

I'm on the following diff:  https://github.com/NixOS/nixpkgs/compare/release-17.09...samdroid-apps:wayland-wip (which is basically just all your patches applied and the XSession->Application change)
