From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa-noglu-17.1.8-drivers: segfault in i915_dri.so
Date: Thu, 02 Nov 2017 18:37:21 +0000
Message-ID: <30758.c341518901@nixpkgs.nixlore.dev>
In-Reply-To: <30758@nixpkgs.nixlore.dev>
References: <30758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30758#issuecomment-341518901
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a matching upstream bug: https://bugs.freedesktop.org/show_bug.cgi?id=101055
They say:

> Seems like you're using the i915g driver - updating the component accordingly.
> As a temporary workaround, you can try the classic i915 driver?

Just trying to override with `galliumDrivers = ["r300" "r600" "radeonsi" "nouveau"];` (without i915) now.
