From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Sat, 17 Mar 2018 02:20:48 +0000
Message-ID: <36893.c373887514@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-373887514
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, I just could not help myself. Apparently, libgweather uses [implicit `install_dir`](https://github.com/GNOME/libgweather/blob/3.28.0/libgweather/meson.build#L60-L66) while Shell [sets it explicitly](https://github.com/GNOME/gnome-shell/blob/3.28.0/src/meson.build#L207-L217).

Indeed, with `install_dir` the path is correct.

We will need to fix the meson patch to determine the path even for implicit `install_dir`: https://github.com/NixOS/nixpkgs/blob/e8cbd446415d960fbae2debf403625c4bfda2dec/pkgs/development/tools/build-managers/meson/gir-fallback-path.patch#L7
