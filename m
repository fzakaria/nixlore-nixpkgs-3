From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midori: update from 0.4.4 to 0.5.6
Date: Thu, 26 Dec 2013 09:06:55 +0000
Message-ID: <1411.c31215449@nixpkgs.nixlore.dev>
In-Reply-To: <1411@nixpkgs.nixlore.dev>
References: <1411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1411#issuecomment-31215449
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the expression looks nice, but I made midori crash after a minute of using:

```
** (.midori-wrapped:16517): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.

(midori4:16517): Gtk-WARNING **: Error loading theme icon 'internet-news-reader' for stock: Icon 'internet-news-reader' not present in theme
1   0x7fe3dfce3297 /nix/store/szd5jj93gfqdj5zlnd668v3fwadrrgap-webkitgtk-2.2.3/lib/libjavascriptcoregtk-3.0.so.0(WTFCrash+0x17) [0x7fe3dfce3297]
2   0x7fe3dfcfe835 /nix/store/szd5jj93gfqdj5zlnd668v3fwadrrgap-webkitgtk-2.2.3/lib/libjavascriptcoregtk-3.0.so.0(_ZN3WTF11OSAllocator18reserveUncommittedEmNS0_5UsageEbbb+0x65) [0x7fe3dfcfe835]
3   0x7fe3dfcfeaef /nix/store/szd5jj93gfqdj5zlnd668v3fwadrrgap-webkitgtk-2.2.3/lib/libjavascriptcoregtk-3.0.so.0(_ZN3WTF21PageAllocationAligned8allocateEmmNS_11OSAllocator5UsageEb+0x5f) [0x7fe3dfcfeaef]
4   0x7fe3dfac7c8e /nix/store/szd5jj93gfqdj5zlnd668v3fwadrrgap-webkitgtk-2.2.3/lib/libjavascriptcoregtk-3.0.so.0(_ZN3JSC11CopiedSpace19tryAllocateSlowCaseEmPPv+0x5ee) [0x7fe3dfac7c8e]
5   0x7fe3dfa2dcb7 /nix/store/szd5jj93gfqdj5zlnd668v3fwadrrgap-webkitgtk-2.2.3/lib/libjavascriptcoregtk-3.0.so.0(_ZN3JSC7JSArray6createERNS_2VMEPNS_9StructureEj+0x107) [0x7fe3dfa2dcb7]
6   0x7fe3dfa2997d /nix/store/szd5jj93gfqdj5zlnd668v3fwadrrgap-webkitgtk-2.2.3/lib/libjavascriptcoregtk-3.0.so.0(+0x23997d) [0x7fe3dfa2997d]
7   0x7fe385c5ecd1 [0x7fe385c5ecd1]
fish: Job 1, '/nix/store/x26xhb054l710dhliv0mkwjn1pj1m5z3-midori-0.5.6/bin/midori ' terminated by signal SIGSEGV (Address boundary error)
```
