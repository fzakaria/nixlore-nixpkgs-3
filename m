From: =?utf-8?q?=D0=90=D0=BB=D0=B5=D0=BA=D1=81=D0=B0=D0=BD=D0=B4=D1=80_=D0=91?= =?utf-8?q?=D0=B0=D0=BD=D1=82=D1=8C=D0=B5=D0=B2?= <balsoft@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fixed merge
Date: Wed, 25 Jul 2018 13:16:56 +0000
Message-ID: <44090.patch.0bf38518637d@nixpkgs.nixlore.dev>
In-Reply-To: <44090@nixpkgs.nixlore.dev>
References: <44090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44090/commits/0bf38518637d83637b01e5cd42d3ac1af5afb5ff
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/wrapper.sh | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/wrapper.sh b/pkgs/applications/office/libreoffice/wrapper.sh
index 913bb83580a6..692e648cca69 100644
--- a/pkgs/applications/office/libreoffice/wrapper.sh
+++ b/pkgs/applications/office/libreoffice/wrapper.sh
@@ -8,21 +8,8 @@ if uname | grep Linux > /dev/null &&
     dbus_tmp_dir="/run/user/$(id -u)/libreoffice-dbus"
     mkdir "$dbus_tmp_dir"
     dbus_socket_dir="$(mktemp -d -p "$dbus_tmp_dir")"
-<<<<<<< HEAD
-    cat "@dbus@/share/dbus-1/system.conf" |
-        grep -v '[<]user[>]messagebus' > "$dbus_socket_dir/system.conf"
-    if test -z "$DBUS_SESSION_BUS_ADDRESS"; then
-        "@dbus@"/bin/dbus-daemon --nopidfile --nofork --config-file "@dbus@"/share/dbus-1/session.conf --address "unix:path=$dbus_socket_dir/session"  >&2 &
-        export DBUS_SESSION_BUS_ADDRESS="unix:path=$dbus_socket_dir/session"
-    fi
-    if test -z "$DBUS_SYSTEM_BUS_ADDRESS"; then
-        "@dbus@"/bin/dbus-daemon --nopidfile --nofork --config-file "$dbus_socket_dir/system.conf" --address "unix:path=$dbus_socket_dir/system" >&2 &
-        export DBUS_SYSTEM_BUS_ADDRESS="unix:path=$dbus_socket_dir/system"
-    fi
-=======
     "@dbus@"/bin/dbus-daemon --nopidfile --nofork --config-file "@dbus@"/share/dbus-1/session.conf --address "unix:path=$dbus_socket_dir/session"  &> /dev/null &
     export DBUS_SESSION_BUS_ADDRESS="unix:path=$dbus_socket_dir/session"
->>>>>>> 1f52bfb67cf... libreoffice: wrapper: do not set SAL_USE_VCLPLUGIN for now
 fi
 
 "@libreoffice@/bin/$(basename "$0")" "$@"
