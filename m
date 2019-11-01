From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itstool: 2.0.2 -> 2.0.6
Date: Fri, 01 Nov 2019 00:34:44 +0000
Message-ID: <72342.c548621804@nixpkgs.nixlore.dev>
In-Reply-To: <72342@nixpkgs.nixlore.dev>
References: <72342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72342#issuecomment-548621804
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(The bisect finished: a2c62e2c9a8657669055c48267ae2d40aadc8250 introduced the zenity build break.)

`gnumeric` -- thanks! Yes, that one is broken.  And that helped me find more upstream issues tracking this: https://github.com/itstool/itstool/issues/22 and https://gitlab.gnome.org/GNOME/libxml2/issues/64

I captured a `valgrind --tool=memcheck` trace of this problem:
```
Process terminating with default action of signal 11 (SIGSEGV)
 Access not within mapped region at address 0x0
   at 0x48B00F4: function_code_fastcall (in /nix/store/w0rck0g2i12c7zmmcmngfpnszc5238ry-python3-3.7.4/lib/libpython3.7m.so.1.0)
   by 0x48E2116: _PyFunction_FastCallDict (in /nix/store/w0rck0g2i12c7zmmcmngfpnszc5238ry-python3-3.7.4/lib/libpython3.7m.so.1.0)
   by 0xD8D438D: libxml_xmlErrorFuncHandler (in /nix/store/p8i1sm5x9bx6967f59fjb63rlm28iajh-libxml2-2.9.9-py/lib/python3.7/site-packages/libxml2mod.so)
   by 0xD948214: xmlParserPrintFileContextInternal (in /nix/store/kyi0j76yy6pnpz55cysx95a1lffp1wlz-libxml2-2.9.9/lib/libxml2.so.2.9.9)
   by 0xD94857B: xmlReportError (in /nix/store/kyi0j76yy6pnpz55cysx95a1lffp1wlz-libxml2-2.9.9/lib/libxml2.so.2.9.9)
   by 0xD94A06C: __xmlRaiseError (in /nix/store/kyi0j76yy6pnpz55cysx95a1lffp1wlz-libxml2-2.9.9/lib/libxml2.so.2.9.9)
   by 0xD94E6C4: xmlFatalErrMsgStrIntStr (in /nix/store/kyi0j76yy6pnpz55cysx95a1lffp1wlz-libxml2-2.9.9/lib/libxml2.so.2.9.9)
   by 0xD95C2AB: xmlParseEndTag2 (in /nix/store/kyi0j76yy6pnpz55cysx95a1lffp1wlz-libxml2-2.9.9/lib/libxml2.so.2.9.9)
   by 0xD960DA5: xmlParseElement (in /nix/store/kyi0j76yy6pnpz55cysx95a1lffp1wlz-libxml2-2.9.9/lib/libxml2.so.2.9.9)
   by 0xD960445: xmlParseContent (in /nix/store/kyi0j76yy6pnpz55cysx95a1lffp1wlz-libxml2-2.9.9/lib/libxml2.so.2.9.9)
   by 0xD960D42: xmlParseElement (in /nix/store/kyi0j76yy6pnpz55cysx95a1lffp1wlz-libxml2-2.9.9/lib/libxml2.so.2.9.9)
   by 0xD960445: xmlParseContent (in /nix/store/kyi0j76yy6pnpz55cysx95a1lffp1wlz-libxml2-2.9.9/lib/libxml2.so.2.9.9)
...
```

The `PyErr_Clear()` is not needed to get Gnumeric to build, so I left it out.

I also created [a gnumeric PR to fix the malformed XML that's causing these errors](https://gitlab.gnome.org/GNOME/gnumeric/merge_requests/3) that itstool / python3Packages.libxml2 fails to handle gracefully.
