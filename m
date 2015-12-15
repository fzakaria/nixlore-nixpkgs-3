From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox fails to start
Date: Tue, 15 Dec 2015 14:48:51 +0000
Message-ID: <11728.c164785621@nixpkgs.nixlore.dev>
In-Reply-To: <11728@nixpkgs.nixlore.dev>
References: <11728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11728#issuecomment-164785621
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phunehehe no, LD_LIBRARY_PATH overrides the system-builtin path and could lead to unforseen problems with programs installed from your regular system
For now, I'd recommend a wrapper in your bin folder:

``` sh
#!/bin/sh
LD_LIBRARY_PATH=... exec dropbox "$@"
```
