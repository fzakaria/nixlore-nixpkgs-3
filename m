From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Sun, 03 Nov 2013 20:04:49 +0000
Message-ID: <1119.c27652752@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-27652752
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got past that error (was missing GI_TYPELIB_PATH env var).

But there is (at least) one more issue:
```
$ ./result/bin/virt-manager --debug
2013-11-03 21:00:58,332 (cliutils:75): virt-manager startup
2013-11-03 21:00:58,332 (.virt-manager-wrapped:199): Launched as: ['/nix/store/gcd4wbaz1l1b4bf80b0drw8c1xd9m28j-virt-manager-0.10.0/share/virt-manager/.virt-manager-wrapped', '--debug']
2013-11-03 21:00:58,332 (.virt-manager-wrapped:200): virt-manager version: 0.10.0
2013-11-03 21:00:58,333 (.virt-manager-wrapped:201): virtManager import: <module 'virtManager' from '/nix/store/gcd4wbaz1l1b4bf80b0drw8c1xd9m28j-virt-manager-0.10.0/share/virt-manager/virtManager/__init__.py'>

** (.virt-manager-wrapped:17077): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
2013-11-03 21:00:58,557 (.virt-manager-wrapped:247): GTK version: 3.8.4

(.virt-manager-wrapped:17077): GLib-GIO-ERROR **: Settings schema 'org.virt-manager.virt-manager' is not installed

Trace/breakpoint trap
```
I have tried to make it find the schema file by setting XDG_DATA_DIRS and GSETTINGS_SCHEMA_DIR but it doesn't work. Maybe I did a typo?

Anyway, my branch is here: https://github.com/bjornfor/nixpkgs/tree/virt-manager-version-bump
