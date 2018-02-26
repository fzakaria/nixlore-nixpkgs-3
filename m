From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux "crashes???" when konsole tab is closed
Date: Mon, 26 Feb 2018 13:38:27 +0000
Message-ID: <35415.c368506332@nixpkgs.nixlore.dev>
In-Reply-To: <35415@nixpkgs.nixlore.dev>
References: <35415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35415#issuecomment-368506332
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Thanks for the debugging. This is probably a regression due to the recent systemd update. I can confirm that I have `KillUserProcesses=no` in `/etc/systemd/logind.conf` but `loginctl -p KillUserProcesses show-session` prints `KillUserProcesses=yes`.
