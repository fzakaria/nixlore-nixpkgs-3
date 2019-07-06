From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git package unnecessarily depends on GCC
Date: Sat, 06 Jul 2019 14:06:18 +0000
Message-ID: <64350.c508929072@nixpkgs.nixlore.dev>
In-Reply-To: <64350@nixpkgs.nixlore.dev>
References: <64350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64350#issuecomment-508929072
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(master)$ ag 'CFLAGS.*-g' Makefile
1155:CFLAGS = -g -O2 -Wall
```

Removing it doesn't help, though. I think stripping would remove anything from `-g`, anyway.
