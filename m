From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No input devices available
Date: Sat, 21 Mar 2020 18:27:50 +0000
Message-ID: <80960.c602083754@nixpkgs.nixlore.dev>
In-Reply-To: <80960@nixpkgs.nixlore.dev>
References: <80960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80960#issuecomment-602083754
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse thanks to @Ma27 we were able to fix the culprit for me. Seems on my system were some leftovers within `$HOME/.config/systemd/user/` which led to
```
% systemctl --user status pulseaudio
Unit pulseaudio.service could not be found.
```
and in the boot journal were entries like
```
% journalctl -b | grep pulseaudio
Mar 19 14:32:54 tutnix systemd[1427]: pulseaudio.service: Failed to open /nix/store/c30jlj541x1vn87dvdswzmx7cq73fgkl-pulseaudio-13.0/lib/systemd/user/pulseaudio.service: No such file or directory
Mar 19 14:32:54 tutnix systemd[1427]: pulseaudio.socket: Failed to open /nix/store/c30jlj541x1vn87dvdswzmx7cq73fgkl-pulseaudio-13.0/lib/systemd/user/pulseaudio.socket: No such file or directory
```
despite
```
% ls -la /etc/systemd/user/pulse*
lrwxrwxrwx 1 root root   95 Jan  1  1970 /etc/systemd/user/pulseaudio.service -> /nix/store/ckijn7gwv48431rps1k555apm5gqlzv4-pulseaudio-13.0/lib/systemd/user/pulseaudio.service
lrwxrwxrwx 1 root root   94 Jan  1  1970 /etc/systemd/user/pulseaudio.socket -> /nix/store/ckijn7gwv48431rps1k555apm5gqlzv4-pulseaudio-13.0/lib/systemd/user/pulseaudio.socket
```
After running `systemctl --user reenable pulseaudio` twice
```
% systemctl --user reenable pulseaudio.service
Failed to reenable unit: Unit file /nix/store/c30jlj541x1vn87dvdswzmx7cq73fgkl-pulseaudio-13.0/lib/systemd/user/pulseaudio.service does not exist.
% systemctl --user reenable pulseaudio.service      
Removed ~/.config/systemd/user/default.target.wants/pulseaudio.service.
Removed ~/.config/systemd/user/pulseaudio.service.
Removed ~/.config/systemd/user/sockets.target.wants/pulseaudio.socket.
Removed ~/.config/systemd/user/pulseaudio.socket.
Created symlink ~/.config/systemd/user/default.target.wants/pulseaudio.service → /nix/store/ckijn7gwv48431rps1k555apm5gqlzv4-pulseaudio-13.0/lib/systemd/user/pulseaudio.service.
Created symlink ~/.config/systemd/user/pulseaudio.service → /nix/store/ckijn7gwv48431rps1k555apm5gqlzv4-pulseaudio-13.0/lib/systemd/user/pulseaudio.service.
Created symlink ~/.config/systemd/user/sockets.target.wants/pulseaudio.socket → /nix/store/ckijn7gwv48431rps1k555apm5gqlzv4-pulseaudio-13.0/lib/systemd/user/pulseaudio.socket.
Created symlink ~/.config/systemd/user/pulseaudio.socket → /nix/store/ckijn7gwv48431rps1k555apm5gqlzv4-pulseaudio-13.0/lib/systemd/user/pulseaudio.socket.
```
Now i guess the glibc failures were due to the fact that the older pulseaudio store path was present at the time of writing.
