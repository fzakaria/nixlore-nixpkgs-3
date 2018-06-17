From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editline: init at 1.15.3
Date: Sun, 17 Jun 2018 01:51:56 +0000
Message-ID: <41950.c397849127@nixpkgs.nixlore.dev>
In-Reply-To: <41950@nixpkgs.nixlore.dev>
References: <41950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41950#issuecomment-397849127
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to remember why I included `dontDisableStatic`; I think it's because of this from the debian README included:

> This is packaged in typical Debian form with a shared library version and
a static library version.  It will be a rare package that wishes to
use the shared library form, the static one is only adds about 12.5kb
to your program.

Not sure if that's how we'd want to use it, or how it's used in general today (since we don't seem to have users in-tree unless they bundle it).

I'll look into multiple outputs...
