From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Could not acquire lock
Date: Thu, 31 Dec 2026 17:25:13 +0000
Message-ID: <398370.c8260874422@nixpkgs.nixlore.dev>
In-Reply-To: <398370@nixpkgs.nixlore.dev>
References: <398370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398370#issuecomment-8260874422
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eyduh Could you please run the following commands while the lock is still held, before killing the process or removing the lock file?

```bash
pid=163663  # Replace with the actual lock holder PID

sudo systemctl list-jobs --no-pager
sudo systemctl status "$pid" --no-pager -l
sudo pstree -alp "$pid"
sudo timeout 5s strace -f -tt -yy -s 0 -p "$pid"
```

I'm particularly interested in whether systemd has any pending jobs while `switch-to-configuration` is stuck.

If there are no pending jobs but the process keeps polling D-Bus every 500 ms, we might be hitting an indefinite wait in [`block_on_jobs()`](https://github.com/NixOS/nixpkgs/blob/7277001d264c/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs#L1078-L1092), possibly due to a missed `JobRemoved` signal. The timeout introduced in #422798 doesn't cover this path.
