From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mesa updates! 10.2.9 -> 10.4.4
Date: Mon, 16 Feb 2015 23:50:39 +0000
Message-ID: <6367.c74592628@nixpkgs.nixlore.dev>
In-Reply-To: <6367@nixpkgs.nixlore.dev>
References: <6367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6367#issuecomment-74592628
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if I'm reading the mesa code right, the constant is used only once, in `src/egl/main/egldriver.c`, within `_eglGetSearchPath()`. It is a constant additional path added to the basename of `EGL_DRIVER` and `EGL_DRIVERS_PATH` environment variables. Shouldn't we be using those instead of making unsupported changes to the build system? Also, scons sets the initial path to `""` (empty string) instead of of .`$(libdir)/egl`.
