From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 5.7.3 -> 5.7.5
Date: Fri, 08 May 2020 19:11:31 +0000
Message-ID: <86995.c625972288@nixpkgs.nixlore.dev>
In-Reply-To: <86995@nixpkgs.nixlore.dev>
References: <86995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86995#issuecomment-625972288
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. That error is supposed to be fixed by:

https://github.com/NixOS/nixpkgs/pull/86995/files#diff-c4f3f089ea0cc55603e11994f21bb334R106
```
gappsWrapperArgs+=(--prefix GDK_PIXBUF_MODULE_FILE : "$(echo ${librsvg.out}/lib/gdk-pixbuf-2.0/*/loaders.cache)")
```

I'm having trouble figuring out how to reproduce that error on my system.
