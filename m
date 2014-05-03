From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add uim: A multilingual input method framework.
Date: Sat, 03 May 2014 05:26:13 +0000
Message-ID: <2450.c42096868@nixpkgs.nixlore.dev>
In-Reply-To: <2450@nixpkgs.nixlore.dev>
References: <2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2450#issuecomment-42096868
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should not pass IMEs as buildInputs to `gtk`,
I'm afraid doing so people will have to build a lot of packages themselves.
Since hydra will not give the version with IME they want.

IMO, input methods should install im modules to its own `out`,
and then a `gtk.immodules` file can be built seperately (like `loaders.cache` of gdk-pixbuf)
