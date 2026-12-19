From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mpd:_switch_qobuz_feature_to_use_md5_via_ffmpeg?= =?utf-8?q?,_enabling_libgcrypt_r=E2=80=A6?=
Date: Sat, 19 Dec 2026 12:25:42 +0000
Message-ID: <604620.c7867007294@nixpkgs.nixlore.dev>
In-Reply-To: <604620@nixpkgs.nixlore.dev>
References: <604620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604620#issuecomment-7867007294
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails when only qobuz is selected: `mpd.override { features = [ "curl" "qobuz" ]; }`. The meson setup does not consider libavutil when `-Dffmpeg=disabled` is passed.

Please contribute a patch that fixes that upstream first.
