From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fondo, notes-up: init
Date: Fri, 22 Feb 2019 18:13:44 +0000
Message-ID: <56172.c466492625@nixpkgs.nixlore.dev>
In-Reply-To: <56172@nixpkgs.nixlore.dev>
References: <56172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56172#issuecomment-466492625
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW when trying to run this, it seems to bail (I'm not using full pantheon bits):
```
$ com.github.philip-scott.notes-up                                                                     12:12:34 on 19-02-22
[INFO 12:12:36.547813] Application.vala:155: Notes-Up version: 1.3
[INFO 12:12:36.547849] Application.vala:157: Kernel version: 4.20.11
[FATAL 12:12:36.692385] file /build/source/src/Widgets/Headerbar.vala: line 126: uncaught error: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.elementary.Contractor was not provided by any .service files (g-dbus-error-quark, 2)
[FATAL 12:12:36.723962] [Gtk] gtk_widget_get_parent: assertion 'GTK_IS_WIDGET (widget)' failed
[FATAL 12:12:36.724005] [Gtk] gtk_widget_freeze_child_notify: assertion 'GTK_IS_WIDGET (widget)' failed
zsh: segmentation fault (core dumped)  com.github.philip-scott.notes-up
```

Is this something to be resolved at the packaging level, or more intrinsic fault regarding compatibility in other environments?
