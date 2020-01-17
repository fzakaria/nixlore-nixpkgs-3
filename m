From: "JeffreyBenjaminBrown" <JeffreyBenjaminBrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Fri, 17 Jan 2020 04:07:34 +0000
Message-ID: <71283.c575455551@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-575455551
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can live code! [Montevideo](https://github.com/JeffreyBenjaminBrown/montevideo) lives again!

But I'm running into, I think, a permissions problem using SuperCollider.

# The problem in brief
SuperCollider is producing the following complaints before starting:
```
Cannot lock down 82280346 byte memory area (Cannot allocate memory)
...
Cannot use real-time scheduling (RR/5)(1: Operation not permitted)
```

Then it starts as normal, but with 11ms output latency -- pretty high. And I'm worried that if I start synths of any complexity (right now it's just a sine wave) it'll run out of memory. In fact I think that's happening -- patterns that used to run fine on the old system are now seeing dropped voices.

82280346 bytes is less than 80 MB, so this seems like a permissions problem, not a resources problem.

# Some ideas
## An inapplicable Ubuntu answer
On Ubuntu, apparently, [the solution](https://askubuntu.com/questions/166126/unable-to-start-jack-cannot-allocate-memory) is to modify `/etc/security/limits.conf` -- which file doesn't exist on my system.

## Should I change security.pam.loginLimits?
Here's waht looks like a [related NixOS issue](https://github.com/NixOS/nixos/issues/293), but I see no way to use `security.pam.loginLimits` to specify a particular group.

# The problem in excessive detail
## What generates the error

This probably doesn't matter, but I'm running a tiny bash script that calls SuperCollider as described in the documentation for [vivid-synth](https://vivid-synth.com/) (a Haskell API for SuperCollider).

```
export SC_JACK_DEFAULT_INPUTS="system"
export SC_JACK_DEFAULT_OUTPUTS="system"
scsynth -u 57110
```

## The error

```
[jeff@jbb-dell:~/code/music/montevideo]$ bash sc-start.sh

[jeff@jbb-dell:~/code/music/montevideo]$ bash sc-start.sh 
Cannot lock down 82280346 byte memory area (Cannot allocate memory)
JackDriver: client name is 'SuperCollider'
SC_AudioDriver: sample rate = 48000.000000, driver's block size = 256
Cannot use real-time scheduling (RR/5)(1: Operation not permitted)
JackClient::AcquireSelfRealTime error
JackDriver: connected  system:capture_1 to SuperCollider:in_1
JackDriver: connected  system:capture_2 to SuperCollider:in_2
JackDriver: connected  SuperCollider:out_1 to system:playback_1
JackDriver: connected  SuperCollider:out_2 to system:playback_2
SuperCollider 3 server ready.
JackDriver: max output latency 10.7 ms
```

## what `systemd-cgtop` shows
In the [NixOS manual chapter on control groups](https://nixos.org/nixos/manual/#sec-cgroups) it mentions that running `systemd-cgtop` will show how much memory groups are using. If I run that, I don't see the `jackaudio` or `audio` groups anywhere in that list:

```
Control Group                                          Tasks   %CPU   Memory  Input/s Output/s
/                                                        793   34.6     5.6G        -        -
user.slice                                               627   32.5     4.8G        -        -
user.slice/user-1000.slice                               623   32.5     4.7G        -        -
user.slice/user-1000.slice/session-2.scope               621   32.5     4.7G        -        -
system.slice                                              85    4.3   633.7M        -        -
system.slice/display-manager.service                       6    3.6   251.8M        -        -
system.slice/docker.service                               30    0.6   191.6M        -        -
system.slice/rngd.service                                  1    0.0     4.5M        -        -
system.slice/NetworkManager.service                        4    0.0    15.6M        -        -
system.slice/ModemManager.service                          3      -     6.9M        -        -
system.slice/cups.service                                  1      -     7.4M        -        -
system.slice/dbus.service                                  1      -     9.9M        -        -
system.slice/dev-hugepages.mount                           -      -   372.0K        -        -
system.slice/dev-mqueue.mount                              -      -    32.0K        -        -
system.slice/nix-daemon.service                            5      -     5.9M        -        -
system.slice/nscd.service                                 11      -     2.7M        -        -
system.slice/polkit.service                                8      -    18.0M        -        -
system.slice/sys-kernel-debug.mount                        -      -    12.0K        -        -
system.slice/system-getty.slice                            1      -   904.0K        -        -
system.slice/system-getty.slice/getty@tty1.service         1      -   904.0K        -        -
system.slice/system-systemd\x2dbacklight.slice             -      -   112.0K        -        -
system.slice/systemd-journald.service                      1      -    38.9M        -        -
system.slice/systemd-logind.service                        1      -     2.2M        -        -
system.slice/systemd-timesyncd.service                     2      -     1.5M        -        -
system.slice/systemd-udevd.service                         1      -    34.7M        -        -
system.slice/udisks2.service                               5      -    11.9M        -        -
system.slice/upower.service                                3      -     4.3M        -        -
system.slice/wpa_supplicant.service                        1      -     4.4M        -        -
user.slice/user-1000.slice/user@1000.service               2      -     2.8M        -        -
user.slice/user-175.slice                                  4      -    93.8M        -        -
user.slice/user-175.slice/session-c1.scope                 2      -    90.3M        -        -
user.slice/user-175.slice/user@175.service                 2      -     3.4M        -        -
```
