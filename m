From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Mon, 19 Mar 2018 22:24:06 +0000
Message-ID: <37369.c374403805@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-374403805
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, hm. You probably meant a different chunk from what GitHub has shown me without JS.

> "-DDEFAULT_EGL_VENDOR_CONFIG_DIRS=\"${driverLink}/share/glvnd/egl_vendor.d:/etc/glvnd/egl_vendor.d:/usr/share/glvnd/egl_vendor.d\""

is ok, but

- that assumes a distro that already does `libglvnd`,
- doesn't solve the libcapsule problem.

To be honest, I would remove all FHS/non-NixOS hacks from this PR so that people would not start to depend on this not-entirely-correct-not-always-working behavior and do everything `nixGL`-style.
