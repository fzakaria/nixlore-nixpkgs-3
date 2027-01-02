From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Sat, 02 Jan 2027 15:23:32 +0000
Message-ID: <604293.c8310088872@nixpkgs.nixlore.dev>
In-Reply-To: <604293@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#issuecomment-8310088872
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604293 --tests`
Commit: `5ce5a19a8d79ad027a8099ed8aed53f4cd0c6762`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- pumpkin.tests.nixos

  ✅ 1 package built:

- pumpkin

---

pumpkin.tests.nixos
<pre>machine # [60690.625147] machine dbus-broker-launch[357]: Looking up NSS user entry for &#x27;systemd-timesync&#x27;...
machine # [60690.625496] machine dbus-broker-launch[357]: NSS returned no entry for &#x27;systemd-timesync&#x27;
machine # [60690.625496] machine dbus-broker-launch[357]: Invalid user-name in /nix/store/kd6vln0xi9pp3arpdvgfl974d8qyazxx-system-path/share/dbus-1/system.d/org.freedesktop.timesync1.conf +16: user=&quot;systemd-timesync&quot;
machine # [60690.625754] machine systemd[1]: Started D-Bus System Message Bus.
machine # [60690.625893] machine systemd[1]: Startup finished in 1.560s.
machine # [60690.628124] machine dbus-broker-launch[357]: Ready
machine # [61589.281620] machine systemd[1]: Starting Cleanup of Temporary Directories...
machine # [61589.307335] machine systemd[1]: systemd-tmpfiles-clean.service: Failed to read pids.max for control group /system.slice/systemd-tmpfiles-clean.service, ignoring: No data available
machine # [61589.307355] machine systemd[1]: systemd-tmpfiles-clean.service: Failed to read pids.max for control group /system.slice/systemd-tmpfiles-clean.service, ignoring: No data available
machine # [61589.307368] machine systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
machine # [61589.307518] machine systemd[1]: Finished Cleanup of Temporary Directories.
[902.01s] !!! Traceback (most recent call last):
[902.01s] !!!   File &quot;&lt;string&gt;&quot;, line 3, in &lt;module&gt;
[902.01s] !!!     machine.wait_for_open_port(25575)
[902.01s] !!!
[902.01s] !!! RequestedAssertionFailed: action timed out after 900.24 seconds (timeout=900.0)
[902.01s] cleanup
[902.01s] kill NspawnMachine (pid 50)
Container machine terminated by signal KILL.
[902.07s] (finished: cleanup, in 0.06 seconds)</pre>
