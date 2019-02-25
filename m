From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with meson
Date: Mon, 25 Feb 2019 21:39:04 +0000
Message-ID: <56199.c467193881@nixpkgs.nixlore.dev>
In-Reply-To: <56199@nixpkgs.nixlore.dev>
References: <56199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199#issuecomment-467193881
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem with configuration options should be fixed with this [1] and this [2]. Just putting this here in case 19.0 comes before 19.1 and we want to use the path options of meson.

Revert `substituteInPlace "$dev/lib/pkgconfig/dri.pc" --replace "\''${prefix}/lib/dri" "${libglvnd.driverLink}/lib/dri"` back to `substituteInPlace "$dev/lib/pkgconfig/dri.pc" --replace '$(drivers)' "${libglvnd.driverLink}"` as well.

[1] https://gitlab.freedesktop.org/mesa/mesa/commit/dcc48664197c7e44684ccfb970a4ae083974d145
[2] https://gitlab.freedesktop.org/mesa/mesa/commit/f6556ec7d126b31da37c08d7cb657250505e01a0
