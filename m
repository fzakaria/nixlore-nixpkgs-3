From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Sat, 15 Sep 2018 08:25:54 +0000
Message-ID: <45950.c421540923@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-421540923
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup. It worked before because autotools allowed adding pre-built documentation to `EXTRA_DIST`, which meson will only support in 0.48: https://github.com/mesonbuild/meson/pull/3906

We already have a bootstrapping glib for tests, so we should be able to re-use it for gtk-doc as well.
