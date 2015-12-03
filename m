From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: munin-node doesn't work for plugins with dots in the name
Date: Thu, 03 Dec 2015 20:10:43 +0000
Message-ID: <11441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11441
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some discussion of this here: https://github.com/NixOS/nixpkgs/pull/1090#issuecomment-26673105

from journalctl -xeu munin-node:

```
Dec 03 20:00:10 nixhost munin-node[2332]: 2015/12/03-20:00:10 [31902] Error output from sensors_fan:
Dec 03 20:00:10 nixhost munin-node[2332]: 2015/12/03-20:00:10 [31902]         Use of uninitialized value in concatenation (.) or string at /nix/store/hb1knkd0f9kh3c8s2r9ip1gaz0f3ys6f-munin-available-plugins/.sensors
Dec 03 20:00:10 nixhost munin-node[2332]: 2015/12/03-20:00:10 [31902]         Use of uninitialized value in concatenation (.) or string at /nix/store/hb1knkd0f9kh3c8s2r9ip1gaz0f3ys6f-munin-available-plugins/.sensors
Dec 03 20:00:10 nixhost munin-node[2332]: 2015/12/03-20:00:10 [31902]         Use of uninitialized value in concatenation (.) or string at /nix/store/hb1knkd0f9kh3c8s2r9ip1gaz0f3ys6f-munin-available-plugins/.sensors
Dec 03 20:00:10 nixhost munin-node[2332]: 2015/12/03-20:00:10 [31902]         Use of uninitialized value in regexp compilation at /nix/store/hb1knkd0f9kh3c8s2r9ip1gaz0f3ys6f-munin-available-plugins/.sensors_-wrapped
Dec 03 20:00:10 nixhost munin-node[2332]: 2015/12/03-20:00:10 [31902] Error output from sensors_fan:
Dec 03 20:00:10 nixhost munin-node[2332]: 2015/12/03-20:00:10 [31902]         Use of uninitialized value in regexp compilation at /nix/store/hb1knkd0f9kh3c8s2r9ip1gaz0f3ys6f-munin-available-plugins/.sensors_-wrapped
Dec 03 20:05:03 nixhost munin-node[2332]: 2015/12/03-20:05:03 [784] Error output from sensors_volt:
Dec 03 20:05:03 nixhost munin-node[2332]: 2015/12/03-20:05:03 [784]         Use of uninitialized value in concatenation (.) or string at /nix/store/hb1knkd0f9kh3c8s2r9ip1gaz0f3ys6f-munin-available-plugins/.sensors_-
Dec 03 20:05:03 nixhost munin-node[2332]: 2015/12/03-20:05:03 [784]         Use of uninitialized value in concatenation (.) or string at /nix/store/hb1knkd0f9kh3c8s2r9ip1gaz0f3ys6f-munin-available-plugins/.sensors_-
Dec 03 20:05:03 nixhost munin-node[2332]: 2015/12/03-20:05:03 [784]         Use of uninitialized value in concatenation (.) or string at /nix/store/hb1knkd0f9kh3c8s2r9ip1gaz0f3ys6f-munin-available-plugins/.sensors_-
Dec 03 20:05:03 nixhost munin-node[2332]: 2015/12/03-20:05:03 [784]         Use of uninitialized value in regexp compilation at /nix/store/hb1knkd0f9kh3c8s2r9ip1gaz0f3ys6f-munin-available-plugins/.sensors_-wrapped l
Dec 03 20:05:03 nixhost munin-node[2332]: 2015/12/03-20:05:03 [784] Error output from sensors_volt:
Dec 03 20:05:03 nixhost munin-node[2332]: 2015/12/03-20:05:03 [784]         Use of uninitialized value in regexp compilation at /nix/store/hb1knkd0f9kh3c8s2r9ip1gaz0f3ys6f-munin-available-plugins/.sensors_-wrapped l
Dec 03 20:05:04 nixhost munin-node[2332]: 2015/12/03-20:05:04 [784] Error output from sensors_temp:
Dec 03 20:05:04 nixhost munin-node[2332]: 2015/12/03-20:05:04 [784]         Use of uninitialized value in concatenation (.) or string at /nix/store/hb1knkd0f9kh3c8s2r9ip1gaz0f3ys6f-munin-available-plugins/.sensors_-
Dec 03 20:05:04 nixhost munin-node[2332]: 2015/12/03-20:05:04 [784]         Use of uninitialized value in concatenation (.) or string at /nix/store/hb1knkd0f9kh3c8s2r9ip1gaz0f3ys6f-munin-available-plugins/.sensors_-
Dec 03 20:05:04 nixhost munin-node[2332]: 2015/12/03-20:05:04 [784]         Use of uninitialized value in concatenation (.) or string at /nix/store/hb1knkd0f9kh3c8s2r9ip1gaz0f3ys6f-munin-available-plugins/.sensors_-
Dec 03 20:05:04 nixhost munin-node[2332]: 2015/12/03-20:05:04 [784]         Use of uninitialized value in regexp compilation at /nix/store/hb1knkd0f9kh3c8s2r9ip1gaz0f3ys6f-munin-available-plugins/.sensors_-wrapped l
Dec 03 20:05:04 nixhost munin-node[2332]: 2015/12/03-20:05:04 [784] Error output from sensors_temp:
Dec 03 20:05:04 nixhost munin-node[2332]: 2015/12/03-20:05:04 [784]         Use of uninitialized value in regexp compilation at /nix/store/hb1knkd0f9kh3c8s2r9ip1gaz0f3ys6f-munin-available-plugins/.sensors_-wrapped l
Dec 03 20:05:05 nixhost munin-node[2332]: 2015/12/03-20:05:05 [784] Error output from munin_stats:
Dec 03 20:05:05 nixhost munin-node[2332]: 2015/12/03-20:05:05 [784]         Error in tempfile() using template /var/run/munin/XXXXXXXXXX: Parent directory (/var/run/munin/) does not exist at /nix/store/51gvwhjhzjbi3
Dec 03 20:05:05 nixhost munin-node[2332]: 2015/12/03-20:05:05 [784] Service 'munin_stats' exited with status 2/0.
```

also, as described in original pull request, interface graphs have really long names including hash, so they get added multiple times

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11441
