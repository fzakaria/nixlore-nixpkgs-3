From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libva: iris_drv_video.so not found
Date: Thu, 23 Apr 2020 10:26:12 +0000
Message-ID: <85850.c618320541@nixpkgs.nixlore.dev>
In-Reply-To: <85850@nixpkgs.nixlore.dev>
References: <85850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85850#issuecomment-618320541
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be an upstream issue that affects only X11 (DRI 2): https://github.com/intel/libva/pull/406
After we update `libva` to [2.7.1](https://github.com/intel/libva/releases/tag/2.7.1) this should be fixed.

As a temporary workaround it should work via `export LIBVA_DRIVER_NAME=i965` (or `iHD`, depending on which driver you prefer).
