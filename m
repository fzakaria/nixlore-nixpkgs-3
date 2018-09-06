From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Thu, 06 Sep 2018 11:09:00 +0000
Message-ID: <45950.c419055602@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-419055602
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more fixes at https://github.com/hedning/nixpkgs/commits/gnome-3.30:

- `xdg-desktop-portal`: fails due to new pipewire, updated this and flatpak and related packages
- `evince` now depends on gspell
- `sysprof` is fixed by updating to 3.30
- `gnome-system-monitor` require meson
- `libgda` has patch upstream now

Some notes on other failures:

- `tracker`: libsoup upgrade is the cause here it seems, build is fixed by reverting (might be good to do as there's a lot of packages that depend on tracker).
- `libunique` fails on a warning
- `libdazzle` fails on a test as noted above
- `gjs`: we need 60 now obviously
- `gnome-online-accounts` fails to produce the `man` output (release notes also mentions telepathy no longer being supported) not sure what the problem is

I'm stuck on spidermonkey [here](https://github.com/hedning/nixpkgs/commit/808c33ce17c5cc5e2fec9642bdbb6065ea050479), getting this error in the configure phase:
```
Traceback (most recent call last):
  File "./../../configure.py", line 127, in <module>
    sys.exit(main(sys.argv))
  File "./../../configure.py", line 34, in main
    return config_status(config)
  File "./../../configure.py", line 122, in config_status
    return config_status(args=[], **encode(sanitized_config, encoding))
  File "/build/firefox-60.2.0/python/mozbuild/mozbuild/config_status.py", line 144, in config_status
    definitions = list(definitions)
  File "/build/firefox-60.2.0/python/mozbuild/mozbuild/frontend/emitter.py", line 184, in emit
    objs = list(emitfn(out))
  File "/build/firefox-60.2.0/python/mozbuild/mozbuild/frontend/emitter.py", line 1134, in emit_from_context
    full_path), context)
mozbuild.frontend.reader.SandboxValidationError:
==============================
FATAL ERROR PROCESSING MOZBUILD FILE
==============================

The error occurred while processing the following file or one of the files it includes:

    /build/firefox-60.2.0/js/src/shell/moz.build

The error occurred when validating the result of the execution. The reported error is:

    Path specified in LOCAL_INCLUDES is not allowed: .. (resolved to /build/firefox-60.2.0/js/src)
```
