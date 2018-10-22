From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi won't work with intel hd graphics
Date: Mon, 22 Oct 2018 21:19:45 +0000
Message-ID: <48807.c431991172@nixpkgs.nixlore.dev>
In-Reply-To: <48807@nixpkgs.nixlore.dev>
References: <48807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48807#issuecomment-431991172
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to open now chromium with this vaapi or even only dri support I think I get very confusing errors:

export LIBGL_DEBUG=verbose
 LD_LIBRARY_PATH=/run/opengl-driver/lib/dri/ chromium --ignore-gpu-blacklist --enable-vaapi

> libGL: pci id for fd 137: 8086:1616, driver i965
> libGL: OpenDriver: trying /run/opengl-driver/lib/dri/tls/i965_dri.so
> libGL: OpenDriver: trying /run/opengl-driver/lib/dri/i965_dri.so
> libGL: dlopen /run/opengl-driver/lib/dri/i965_dri.so failed (/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/libm.so.6: version `GLIBC_2.27' not found (required by /run/opengl-d
> river/lib/dri/i965_dri.so))                                           

is glibc not at the right version?
