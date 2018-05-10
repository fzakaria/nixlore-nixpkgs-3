From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Fix taffybar
Date: Thu, 10 May 2018 07:02:15 +0000
Message-ID: <40186.c387970540@nixpkgs.nixlore.dev>
In-Reply-To: <40186@nixpkgs.nixlore.dev>
References: <40186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40186#issuecomment-387970540
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems response files don't fix this because gcc _itself_ calls binaries with too long arguments:

```
using a response file
gcc: error trying to exec '/nix/store/1c65cfy34vqgkfavd0hlvcsyj1qdax04-gcc-7.3.0/libexec/gcc/x86_64-unknown-linux-gnu/7.3.0/collect2': execv: Argument list too long
```

So... what do we do from here?

EDIT: reading gcc's source code -- there's no visible way to force it to pass arguments to its child processes via a file too.
