From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmux server exits when display-manager.service restarts
Date: Sun, 18 Jun 2017 08:32:58 +0000
Message-ID: <26687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26687
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to be that I could restart the systemd service
`display-manager.service` and my tmux server (started from a terminal
emulator in the X session under the display manager) would remain in
the background, and I could attach to it after logging back in through
the restarted display manager.

Now, the tmux server exits when I restart `display-manager.service`.
I'm not saying this is necessarily a bug — it may just be a feature
similar to `KillUserProcesses` working as intended — but does anyone
around know how to prevent the tmux server from exiting when the
display manager does? (I'm only seeing results about
`KillUserProcesses` from Google, and I've long had that set to `no`.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26687
