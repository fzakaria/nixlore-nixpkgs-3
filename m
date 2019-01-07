From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross glibc retains references to static gcc
Date: Mon, 07 Jan 2019 20:03:40 +0000
Message-ID: <35251.c452063491@nixpkgs.nixlore.dev>
In-Reply-To: <35251@nixpkgs.nixlore.dev>
References: <35251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35251#issuecomment-452063491
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this in #53424 and after some experimentation landed here.

I commented out the glibc [`dontStrip = true`](https://github.com/NixOS/nixpkgs/blob/staging/pkgs/development/libraries/glibc/common.nix#L212) line and all the extra dependencies fell away.  Closure size went from 300M to 28M.  So yes, it is debug info.
