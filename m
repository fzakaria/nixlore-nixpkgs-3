From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Locale-related error on running gawk
Date: Thu, 20 Aug 2015 16:53:19 +0000
Message-ID: <9371.c133074179@nixpkgs.nixlore.dev>
In-Reply-To: <9371@nixpkgs.nixlore.dev>
References: <9371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9371#issuecomment-133074179
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got the same problem. A workaround is to export LOCALE_ARCHIVE, e.g.

```
export LOCALE_ARCHIVE="/nix/store/w5is4fda72mrq9pzi51inp9ylp9hbwwx-glibc-locales-2.21/lib/locale/locale-archive"
```

It's kinda ugly because it includes the hash of glibc, but does the trick.
