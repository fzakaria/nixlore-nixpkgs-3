From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot add printer with GNOME GUI (grayed out)
Date: Fri, 01 Jan 2016 15:08:56 +0000
Message-ID: <12058.c168312512@nixpkgs.nixlore.dev>
In-Reply-To: <12058@nixpkgs.nixlore.dev>
References: <12058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12058#issuecomment-168312512
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've packaged cups-pk-helper in my local tree. I got a bit further. I could click on the 'Add new printer' button, it found my network printer (with avahi/DNS-SD I think) but then failed when I tried to add it:

```
(gnome-control-center:18733): printers-cc-panel-WARNING **: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.fedoraproject.Config.Printing was not provided by any .service files
(gnome-control-center:18733): printers-cc-panel-WARNING **: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.PackageKit was not provided by any .service files
(gnome-control-center:18733): printers-cc-panel-WARNING **: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.fedoraproject.Config.Printing was not provided by any .service files
(gnome-control-center:18733): printers-cc-panel-WARNING **: Installation of the new printer failed.
```

So there is still some packaging work left.
