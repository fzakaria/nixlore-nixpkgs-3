From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wireguard:_restart_on_failure\nAs_a_oneshot_ser?= =?utf-8?q?vice,_if_the_startup_f=E2=80=A6?=
Date: Thu, 30 May 2019 14:30:00 +0000
Message-ID: <61971.c497350217@nixpkgs.nixlore.dev>
In-Reply-To: <61971@nixpkgs.nixlore.dev>
References: <61971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61971#issuecomment-497350217
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No it doesn't. This makes systemd restart the service for any failure.

The correct way to approach this is to keep it as a oneshot, but set the environment variable `WG_ENDPOINT_RESOLUTION_RETRIES=infinity` on the next snapshot.
