From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notify-osd no longer builds
Date: Fri, 29 Apr 2016 07:59:08 +0000
Message-ID: <15074.c215653007@nixpkgs.nixlore.dev>
In-Reply-To: <15074@nixpkgs.nixlore.dev>
References: <15074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15074#issuecomment-215653007
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because `notify-osd` locates the binary via pkgconfig, which has:

```
prefix=/nix/store/hxsbjbjn7g1j1cf60n228yi9wnzrl4yk-dbus-glib-0.104
exec_prefix=${prefix}
```

I've seen this several times now; I wonder if we should globally pass `--exec-prefix` as well when passing `--bindir`.

cc @vcunat
