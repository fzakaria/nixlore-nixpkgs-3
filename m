From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd is out of date.
Date: Tue, 13 Mar 2018 18:23:54 +0000
Message-ID: <36918.c372769185@nixpkgs.nixlore.dev>
In-Reply-To: <36918@nixpkgs.nixlore.dev>
References: <36918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36918#issuecomment-372769185
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a recent change there: upstream systemd has long defaulted to breaking the very idea of screen, tmux and POSIX-required nohup by cleaning up user processes on logout regardless of the daemonised state. This is apparently because Gnome cannot keep track of its own daemons, and also cannot put them into a separate cgroup. When that version landed in Nixpkgs, NixOS default config for logind has been updated to switch this functionality off. Recently, config handling has changed, so just the default got patched.

Also, the log shows that special handling of / and /usr is extended to /nix and /nix/storem, that hardcoded /lib/modules check is removed etc.
