From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add uim: A multilingual input method framework.
Date: Sat, 03 May 2014 07:01:50 +0000
Message-ID: <2450.c42098182@nixpkgs.nixlore.dev>
In-Reply-To: <2450@nixpkgs.nixlore.dev>
References: <2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2450#issuecomment-42098182
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your comment. Lack of prebuild binaries is indeed an important problem. Rebuilding nearly all GUI applications whenever an IM is updated would be painful.
Meanwhile, we cannot use GTK+ 2 applications and GTK+ 3 applications simultaneously with a simple method. UIM provides different binaries for GTK+ 2 and GTK+ 3. As far as I know, the only way to specify different binaries for GTK+ 2 and GTK+ 3 is overriding `${gtk3}/lib/gtk-3.0/3.0.0/immodules.cache` and `${gtk}/lib/gtk-2.0/2.10.0/immodules.cache`. GTK+ 3 loads `immodules.cache` from those places:
- `GTK_IM_MODULE_FILE` environment variable,
- `GTK_EXE_PREFIX/gtk-3.0/3.0.0/immodules.cache` where GTK_EXE_PREFIX is a environment variable, or
- `${gtk3}/lib/gtk-3.0/3.0.0/immodules.cache`.

`GTK_IM_MODULE_FILE` is shared by GTK+ 2 and GTK+ 3, so that we can not use it. `GTK_EXE_PREFIX` affects not only IM modules but also other modules.

Possible solusions:
- pass IMEs as buildInputs to `gtk` and `gtk3` (my option)
- patch GTK+ to load `immodules.cache` from `/etc`, `/run/current-system/sw/lib`,  or some other appropriate places
- patch GTK+ to load `immodules.cache` from different environment variables, that is, `GTK2_IM_MODULE_FILE` and `GTK3_IM_MODULE_FILE`
