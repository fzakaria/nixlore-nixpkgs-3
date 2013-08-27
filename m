From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix texLiveFull on darwin
Date: Tue, 27 Aug 2013 00:03:17 +0000
Message-ID: <700.c23304547@nixpkgs.nixlore.dev>
In-Reply-To: <700@nixpkgs.nixlore.dev>
References: <700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/700#issuecomment-23304547
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual error I get is here:

```
In file included from stubs.c:10:0:
/usr/include/tk.h:75:23: fatal error: X11/Xlib.h: No such file or directory
compilation terminated.
make[1]: *** [stubs.o] Error 1
make[1]: Leaving directory `/private/var/folders/rq/lwkf8kc118sg3d92t122_qrw0000gn/T/nix-build-ruby-1.8.7-p371.drv-0/ruby-1.8.7-p371/ext/tk'
make: *** [all] Error 1
```

I could try fixing this by disabling tk. Any thoughts?
