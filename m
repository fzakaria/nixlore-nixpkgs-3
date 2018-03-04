From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gdk=5Fpixbuf:_2.36.7_=E2=86=92_2.36.11?=
Date: Sun, 04 Mar 2018 22:37:55 +0000
Message-ID: <36312.c370270925@nixpkgs.nixlore.dev>
In-Reply-To: <36312@nixpkgs.nixlore.dev>
References: <36312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36312#issuecomment-370270925
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the `shared-mime-info`, it was [always required](https://github.com/GNOME/gdk-pixbuf/blob/e48c4d5d69bed5b93a1cc63df21ff97dcecc658c/meson.build#L189), they just did not check for it during build. We have the following options:

1. Add it during build and ignore it at runtime as before.
2. Patch glib [[1]](https://github.com/GNOME/gdk-pixbuf/blob/55776b0d13f7e06b529346d8fc008d28c63f3766/gdk-pixbuf/gdk-pixbuf-io.c#L864) → [[2]](https://github.com/GNOME/glib/blob/777f1fc5d7692cf27bfe51387840d4066c98cbf8/gio/gcontenttype.c#L632) → [[3]](https://github.com/GNOME/glib/blob/777f1fc5d7692cf27bfe51387840d4066c98cbf8/gio/xdgmime/xdgmime.c#L452) → [[4]](https://github.com/GNOME/glib/blob/777f1fc5d7692cf27bfe51387840d4066c98cbf8/gio/xdgmime/xdgmime.c#L258)
