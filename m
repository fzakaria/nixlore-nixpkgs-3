From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift-gtk: Can't find GTK
Date: Tue, 29 Sep 2015 16:16:52 +0000
Message-ID: <10097.c144108682@nixpkgs.nixlore.dev>
In-Reply-To: <10097@nixpkgs.nixlore.dev>
References: <10097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10097#issuecomment-144108682
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success!  Thanks @nckx.  I'm using Redshift with manual location anyway.  Works (albeit without the icon) with some harmless warnings (edit: built without geoclue since it's optional and I'm not using it):

```
$ redshift/bin/redshift-gtk -l manual

** (.redshift-gtk-wrapped:4556): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
ERROR:root:Could not find any typelib for AppIndicator3
Gtk-Message: GtkDialog mapped without a transient parent. This is discouraged.
```
