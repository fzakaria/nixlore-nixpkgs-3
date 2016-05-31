From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pulseaudio realtime error with jackdbus integration
Date: Tue, 31 May 2016 05:32:38 +0000
Message-ID: <15851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15851
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

when pulseaudio connects to jack over dbus, an error is generated because jack (or maybe pulseaudio, I'm not sure) is unable to set itself to a realtime priority.
### Steps to reproduce

from a clean boot. The initial `restart` is due to https://github.com/NixOS/nixpkgs/issues/15850, which I believe to be an entirely unrelated issue.
```
[anders@gurney:~]
$ systemctl --user restart pulseaudio
[anders@gurney:~]
$ systemctl --user status pulseaudio
● pulseaudio.service - PulseAudio Server
   Loaded: loaded (/nix/store/zcqqaw2w6p8n2pp4c7h4czx6ldia0qmj-unit-pulseaudio.service/pulseaudio.service; static; vendor preset: enabled)
   Active: active (running) since Mon 2016-05-30 22:25:22 PDT; 4s ago
 Main PID: 1373 (pulseaudio)
   CGroup: /user.slice/user-1000.slice/user@1000.service/pulseaudio.service
           └─1373 /nix/store/vijnj53rskw5ijcrlp0cngb8f9s6y1am-pulseaudio-8.0/bin/pulseaudio --daemonize=no

May 30 22:25:22 gurney systemd[964]: Starting PulseAudio Server...
May 30 22:25:22 gurney systemd[964]: Started PulseAudio Server.
[anders@gurney:~]
$ jack_control start
--- start
[anders@gurney:~]
$ systemctl --user status pulseaudio
● pulseaudio.service - PulseAudio Server
   Loaded: loaded (/nix/store/zcqqaw2w6p8n2pp4c7h4czx6ldia0qmj-unit-pulseaudio.service/pulseaudio.service; static; vendor preset: enabled)
   Active: active (running) since Mon 2016-05-30 22:25:22 PDT; 17s ago
 Main PID: 1373 (pulseaudio)
   CGroup: /user.slice/user-1000.slice/user@1000.service/pulseaudio.service
           └─1373 /nix/store/vijnj53rskw5ijcrlp0cngb8f9s6y1am-pulseaudio-8.0/bin/pulseaudio --daemonize=no

May 30 22:25:22 gurney systemd[964]: Starting PulseAudio Server...
May 30 22:25:22 gurney systemd[964]: Started PulseAudio Server.
May 30 22:25:38 gurney pulseaudio[1373]: W: [pulseaudio] sink.c: Default and alternate sample rates are the same.
May 30 22:25:38 gurney pulseaudio[1373]: W: [pulseaudio] module-jack-sink.c: JACK error >Cannot use real-time scheduling (RR/5)(1: Operation not permitted)<
May 30 22:25:38 gurney pulseaudio[1373]: W: [pulseaudio] module-jack-sink.c: JACK error >JackClient::AcquireSelfRealTime error<
May 30 22:25:38 gurney pulseaudio[1373]: W: [pulseaudio] source.c: Default and alternate sample rates are the same.
May 30 22:25:38 gurney pulseaudio[1373]: W: [pulseaudio] module-jack-source.c: JACK error >Cannot use real-time scheduling (RR/5)(1: Operation not permitted)<
May 30 22:25:38 gurney pulseaudio[1373]: W: [pulseaudio] module-jack-source.c: JACK error >JackClient::AcquireSelfRealTime error<
```
I do have sufficient permissions through limits.conf to execute realtime processes
```
[anders@gurney:~]
$ groups
users wheel audio docker
[anders@gurney:~]
$ chrt -rr 1 true
[anders@gurney:~]
$ echo $?
0
[anders@gurney:~]
$ ulimit -a
core file size          (blocks, -c) 0
data seg size           (kbytes, -d) unlimited
scheduling priority             (-e) 0
file size               (blocks, -f) unlimited
pending signals                 (-i) 31196
max locked memory       (kbytes, -l) unlimited
max memory size         (kbytes, -m) unlimited
open files                      (-n) 99999
pipe size            (512 bytes, -p) 8
POSIX message queues     (bytes, -q) 819200
real-time priority              (-r) 99
stack size              (kbytes, -s) 8192
cpu time               (seconds, -t) unlimited
max user processes              (-u) 31196
virtual memory          (kbytes, -v) unlimited
file locks                      (-x) unlimited
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15851
