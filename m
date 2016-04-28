From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: propagate dependency on pcre
Date: Thu, 28 Apr 2016 13:01:28 +0000
Message-ID: <15046.c215415906@nixpkgs.nixlore.dev>
In-Reply-To: <15046@nixpkgs.nixlore.dev>
References: <15046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15046#issuecomment-215415906
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested GRegex without the propagated libpcre and it seemed to work.

What led me to believe propagation was required is the output of CMake when including glib-2.0:

```
Package libpcre was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre', required by 'glib-2.0', not found
```

I'm absolutely clueless if this is a bug in autoconf/pkg-config (should ignore Requires.private completely when building shared?) or whether .pc files should be available even for private dependencies.

Any thoughts?
