From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libidn2 does not build on Darwin
Date: Thu, 09 Feb 2017 21:10:53 +0000
Message-ID: <22595.c278774775@nixpkgs.nixlore.dev>
In-Reply-To: <22595@nixpkgs.nixlore.dev>
References: <22595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22595#issuecomment-278774775
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @fpletz 

I took a quick peek and those headers are marked as gnulib headers in the source:

```c
/* Gnulib headers. */
#include "error.h"
#include "gettext.h"
```

How do they normally get there on a Linux build? I don't see them in the source tree.
