From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wireguard:_restart_on_failure\nAs_a_oneshot_ser?= =?utf-8?q?vice,_if_the_startup_f=E2=80=A6?=
Date: Tue, 28 May 2019 19:55:42 +0000
Message-ID: <61971.c496664861@nixpkgs.nixlore.dev>
In-Reply-To: <61971@nixpkgs.nixlore.dev>
References: <61971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61971#issuecomment-496664861
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm don't know if that is the right behavior for wg(8), but somewhere -- yes -- there should be an effectively infinite retry.

_As an aside, due to the limitations of how wireguard implements DNS resolution (only doing the lookup once, not obeying TTLs, not supporting multiple A / AAAA records), I wonder if it would be better for wireguard to not do it at all. As an end user, I was surprised by these details. However, that is almost certainly not on topic for this thread._
