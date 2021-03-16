From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General problems with environment variable wrappers
Date: Tue, 16 Mar 2021 17:12:04 +0000
Message-ID: <60260.c800449575@nixpkgs.nixlore.dev>
In-Reply-To: <60260@nixpkgs.nixlore.dev>
References: <60260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60260#issuecomment-800449575
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to share my point of view which is a bit different than those presented here. What if instead of focusing on improving wrappers we try to get rid of the problem they are solving. For example `wrapQtAppsHook` won't be needed if Qt library itself will know where to search for modules by default. I think symilar solution can be applied to other cases like the one with `GDK_PIXBUF_MODULE_FILE`.

I was bitten by this recently (Emacs propagated an incompatible `GDK_PIXBUF_MODULE_FILE` into child shells).  How would you get rid of the `GDK_PIXBUF_MODULE_FILE` environment variable?
