From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Volume wheel on Corsair K70 erratic (debouncing?) since 19.09
Date: Sat, 26 Oct 2019 17:24:52 +0000
Message-ID: <72035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72035
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After upgrading to NixOS 19.09, the volume wheel on my keyboard (Corsair K70 RGB RAPIDFIRE) has stopped working correctly.

Now when I roll it very fast, as one usually does with a volume wheel, it only very intermittently increases/decreases the volume by one 'tick', skipping most of the steps. If I roll it slower, it doesn't skip steps, and behaves as before.

This looks like debouncing behaviour, with something erroneously debouncing the "volume up/down" keypresses, but it doesn't seem to be happening on the Xorg  or libinput level, like with the [RollerMouse double-click issue](https://bugs.launchpad.net/ubuntu/+source/libinput/+bug/1767660?comments=all); `xinput test` suggests that all of the keypress events *are* occurring correctly.

The debouncing appears to be happening on a different level (PulseAudio perhaps?), or there's some other sort of timing issue involved somewhere.

**To Reproduce**
Steps to reproduce the behavior:
1. Have a Corsair K70 (or presumably other keyboard with a volume wheel that translates to keypresses?)
2. Roll the volume wheel up/down very rapidly.
3. Observe the volume changes "stuttering" and skipping a lot of steps.

**Expected behavior**

Each volume wheel 'tick' should result in a volume increment/decrement, regardless of how fast the wheel is spun.

**Screenshots**

n/a

**Additional context**

I'm running KDE Plasma and PulseAudio. I don't know on what level the issue is occurring.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.907.f6dac808387 (Loris)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
 - channels(sven): `""`
 - channels(root): `"nixos-19.09.907.f6dac808387"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: pulseaudio
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72035
