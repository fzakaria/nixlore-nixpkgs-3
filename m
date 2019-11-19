From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager: 1.20.4 -> 1.20.6
Date: Tue, 19 Nov 2019 10:24:40 +0000
Message-ID: <73598.c555439205@nixpkgs.nixlore.dev>
In-Reply-To: <73598@nixpkgs.nixlore.dev>
References: <73598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73598#issuecomment-555439205
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While reviewing something else on staging I got:
```console
builder for '/nix/store/l438saam1469mjazfpv52awkk2fdvrpx-network-manager-1.20.6.drv' failed with exit code 1; last 10 log lines:
  patching file src/nm-core-utils.c
  applying patch /nix/store/s530j703x3rwc7c713f47khjch8d9wk4-fix-install-paths.patch
  patching file meson.build
  patching file src/settings/plugins/ifcfg-rh/meson.build
  applying patch /nix/store/x0kw3z3xa0ym89cmiz41x2mzr0s3inmk-4c11364201c094ad19ab9980ea6051a82bd2a550.patch
  patching file config.h.meson
  Reversed (or previously applied) patch detected!  Assume -R? [n] 
  Apply anyway? [n] 
  Skipping patch.
  1 out of 1 hunk ignored -- saving rejects to file config.h.meson.rej
```

Looking at [upstream config.h.meson](https://gitlab.freedesktop.org/NetworkManager/NetworkManager/blob/1.20.6/config.h.meson#L228) for 1.20.6 it seems the patch fetched from Gitlab to solve #72330 is not needed anymore.
