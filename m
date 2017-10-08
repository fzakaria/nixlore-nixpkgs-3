From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox: 55.0.3 -> 56.0.1, firefox-esr: 52.3.0esr -> 52.4.0esr [Critical security fixes]
Date: Sun, 08 Oct 2017 16:19:58 +0000
Message-ID: <30143.c335017730@nixpkgs.nixlore.dev>
In-Reply-To: <30143@nixpkgs.nixlore.dev>
References: <30143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30143#issuecomment-335017730
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke thunderbird build (it's the latest release).  It now fails with:
```
In file included from /tmp/nix-build-thunderbird-52.4.0.drv-0/objdir/dist/include/ScopedNSSTypes.h:16:0,
                 from /tmp/nix-build-thunderbird-52.4.0.drv-0/thunderbird-52.4.0/mozilla/netwerk/base/BackgroundFileSaver.h:15,
                 from /tmp/nix-build-thunderbird-52.4.0.drv-0/thunderbird-52.4.0/mozilla/netwerk/base/BackgroundFileSaver.cpp:7,
                 from /tmp/nix-build-thunderbird-52.4.0.drv-0/objdir/netwerk/base/Unified_cpp_netwerk_base0.cpp:11:
/tmp/nix-build-thunderbird-52.4.0.drv-0/objdir/dist/system_wrappers/cert.h:3:23: fatal error: cert.h: No such file or directory
 #include_next <cert.h>
                       ^
compilation terminated.
```
