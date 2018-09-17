From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdk-pixbuf depends on shared-mime-info
Date: Mon, 17 Sep 2018 04:58:01 +0000
Message-ID: <39493.c421890512@nixpkgs.nixlore.dev>
In-Reply-To: <39493@nixpkgs.nixlore.dev>
References: <39493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39493#issuecomment-421890512
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, I'm wrapping my program with
```
export GDK_PIXBUF_MODULE_FILE="${pkgs.librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
```

taken from https://github.com/NixOS/nixpkgs/pull/32787 (and the subsequent https://github.com/NixOS/nixpkgs/commit/0dd6bd214da0b3ec79400a2910a0ca0a580eccf8)
