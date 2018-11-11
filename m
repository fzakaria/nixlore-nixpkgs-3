From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Sun, 11 Nov 2018 16:42:47 +0000
Message-ID: <46020.c437685071@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-437685071
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-437651775, our `gir-fallback-path.patch` is apparently still needed. The old patch is not really trivially portable, since our [`--fallback-library-path` hack](https://github.com/NixOS/nixpkgs/blob/e2bae133a70fe5a8978a71016c2118a49c9f540d/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch) does not expect multiple libraries that are [now supported](https://github.com/mesonbuild/meson/pull/4000).
