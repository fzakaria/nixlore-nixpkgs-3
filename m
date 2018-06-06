From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdk-pixbuf: fix loader.cache on darwin
Date: Wed, 06 Jun 2018 17:05:06 +0000
Message-ID: <41559.c395142617@nixpkgs.nixlore.dev>
In-Reply-To: <41559@nixpkgs.nixlore.dev>
References: <41559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41559#issuecomment-395142617
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, just wanted to make sure because the loader libraries still look weird. They don't have a `LC_ID_DYLIB` entry, but it's possible that doesn't matter with dlopen.

```
$ otool -D /nix/store/46p4pwysjj536xyxb9f61n4c8j7rl54d-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so
/nix/store/46p4pwysjj536xyxb9f61n4c8j7rl54d-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so:
```
