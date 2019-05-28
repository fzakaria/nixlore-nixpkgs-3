From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wireguard:_restart_on_failure\nAs_a_oneshot_ser?= =?utf-8?q?vice,_if_the_startup_f=E2=80=A6?=
Date: Tue, 28 May 2019 19:46:30 +0000
Message-ID: <61971.c496661593@nixpkgs.nixlore.dev>
In-Reply-To: <61971@nixpkgs.nixlore.dev>
References: <61971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61971#issuecomment-496661593
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs, no, but scenario yes. Imagine a case where you're using wireguard on a hard to reach system with unreliable power and unreliable internet. The power and internet fails. The power comes on, but the internet remains failed for a long time. Eventually the internet comes up. The current behavior in NixOS will allow the tunnel to come back up shortly after.
