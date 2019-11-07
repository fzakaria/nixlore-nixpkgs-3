From: "RumataEstor" <RumataEstor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Install_git=E2=80=99s_bash_completion_so_that_i?= =?utf-8?q?t_is_loaded_on_demand?=
Date: Thu, 07 Nov 2019 00:18:12 +0000
Message-ID: <68366.c550561333@nixpkgs.nixlore.dev>
In-Reply-To: <68366@nixpkgs.nixlore.dev>
References: <68366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68366#issuecomment-550561333
X-GitHub-Login: RumataEstor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sorbits Yes, that works and I thought to use that variable but it was not defined in my environment and that's probably the default state. As `__load_completion` uses `for dir in ${XDG_DATA_DIRS:-/usr/local/share:/usr/share};` if I set it to only my value, I'll lose completions loaded from the base OS (I'm on MacOS) if there are any.

There might be some other use cases for that variable I'm not aware of, so I think it would be better to either populate `XDG_DATA_DIRS` fully in `~/.nix-profile/etc/profile.d/nix.sh`, or to not touch it at all and to use some other variable only for completions.
