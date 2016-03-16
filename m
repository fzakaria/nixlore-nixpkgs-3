From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/xserver:_Changed_xrandrHeads_to_support_c?= =?utf-8?q?orresponding_monitor_s=E2=80=A6?=
Date: Wed, 16 Mar 2016 09:17:04 +0000
Message-ID: <13916.c197222811@nixpkgs.nixlore.dev>
In-Reply-To: <13916@nixpkgs.nixlore.dev>
References: <13916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13916#issuecomment-197222811
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, maybe we should then feed even the simple strings into the submodule, imply a `rightOf` and do the generation at the submodule level. That way it's also easier to follow while reading the manual and you can do things as `{ output = "foo"; above = "another output"; }`, which then does the right thing and doesn't imply the defaults.
