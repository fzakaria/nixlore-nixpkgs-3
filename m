From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading spotify to 1.0.59 causes segfault
Date: Sat, 22 Jul 2017 13:56:48 +0000
Message-ID: <27560.c317185289@nixpkgs.nixlore.dev>
In-Reply-To: <27560@nixpkgs.nixlore.dev>
References: <27560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27560#issuecomment-317185289
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It definitely has to do with `libcef`. Replacing libcef fixes the issue:

```
      cp ${/tmp/libcef.so} $out/share/spotify
```
(where `/tmp/libcef` is the libcef of a previous spotify version)
