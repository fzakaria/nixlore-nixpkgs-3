From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Samba (nmbd) 4.3.11 crashes
Date: Wed, 28 Sep 2016 23:22:10 +0000
Message-ID: <19013.c250329920@nixpkgs.nixlore.dev>
In-Reply-To: <19013@nixpkgs.nixlore.dev>
References: <19013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19013#issuecomment-250329920
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, we have disabled bundling any libs in samba (including tevent) but the problematic file is still used, as if I delete it I get an error even though I made tevent put it into `$out/include`:

```
../source3/lib/events.c:22:40: fatal error: lib/tevent/tevent_internal.h: No such file or directory
```

That really undermined my confidence that samba can compile reliably against separate tevent (without tweaking their build system). I believe we should bundle it for now, as almost no other package uses tevent and it might save us some more surprises in future.

Can you test that samba runs OK after #19062?
