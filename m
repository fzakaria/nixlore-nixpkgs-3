From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] new empathy, folks and clutter-gst packages, with related lib changes
Date: Thu, 20 Feb 2014 23:53:40 +0000
Message-ID: <1797.c35684219@nixpkgs.nixlore.dev>
In-Reply-To: <1797@nixpkgs.nixlore.dev>
References: <1797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1797#issuecomment-35684219
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman folks tests are failing when built in chroot:

```
Failed to start message bus: Failed to open "/etc/dbus-1/session.conf": No such file or directory
../../tests/tools/execute-test.sh: line 18:  3538 Trace/breakpoint trap   "$@" > capture-$$.log 2>&1
/StoreRemoved/single store: GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.

(/tmp/nix-build-folks-0.9.6.drv-0/folks-0.9.6/tests/eds/.libs/lt-store-removed:3538): GLib-GObject-CRITICAL **: g_object_unref: assertion 'G_IS_OBJECT (object)' failed

FAIL: anti-linking (exit: 133)
==============================
```
