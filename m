From: "cresh" <cresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with sandboxing on macOS & Emacs
Date: Thu, 26 Sep 2019 07:29:51 +0000
Message-ID: <47413.c535377211@nixpkgs.nixlore.dev>
In-Reply-To: <47413@nixpkgs.nixlore.dev>
References: <47413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47413#issuecomment-535377211
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able to launch Emacs.app on macOS Catalina 10.15 due to a sandboxing issue. I'm on macOS Catalina Version 10.15 Beta (19A573a) and followed https://github.com/NixOS/nix/issues/2925#issuecomment-522957892 to mount a APFS volume under /nix and rebuild all my derivations using `nix-env (Nix) 2.3` and the default channel.

```
> open ~/.nix-profile/Applications/Emacs.app
LSOpenURLsWithRole() failed with error -10810 for the file /nix/store/ymy7w1197ifjn52avnm00sds26qi7ndb-emacs-26.3/Applications/Emacs.app.
````

`system.log` shows:

```
Sep 26 09:13:30 calculon com.apple.xpc.launchd[1] (org.gnu.Emacs.3480[47013]): Service exited with abnormal code: 134
```
There is also an Crash Report for the process:

```
Process:               Emacs [47055]
Path:                  /Volumes/VOLUME/*/Emacs.app/Contents/MacOS/Emacs-
Identifier:            Emacs-
Version:               ???
Code Type:             X86-64 (Native)
Parent Process:        ??? [47013]
User ID:               501

Date/Time:             2019-09-26 09:13:30.143 +0200
OS Version:            Mac OS X 10.15 (19A573a)
Report Version:        12
Bridge OS Version:     4.0 (17P50566a)
Anonymous UUID:        0C3C5FB4-E2F0-748B-53CD-99619D46A967

Sleep/Wake UUID:       DABE17AF-2DFB-4B8C-8B46-7AB04FD16BCC

Time Awake Since Boot: 20000 seconds
Time Since Wake:       2800 seconds

System Integrity Protection: enabled

Crashed Thread:        Unknown

Exception Type:        EXC_CRASH (SIGABRT)
Exception Codes:       0x0000000000000000, 0x0000000000000000
Exception Note:        EXC_CORPSE_NOTIFY

Termination Reason:    DYLD, [0x6] Filesystem Sandbox

Dyld Error Message:
  Library not loaded: /Volumes/VOLUME/*/libncursesw.6.dylib
  Referenced from: /Volumes/VOLUME/*/Emacs.app/Contents/MacOS/Emacs-
  Reason: no suitable image found.  Did find:
        file system sandbox blocked open() of '/Volumes/VOLUME/*/libncursesw.6.dylib'
        file system sandbox blocked open() of '/Volumes/VOLUME/*/libncursesw.6.dylib'

Binary images description not available
```

Any advice on how to possibly fix this for Catalina?
