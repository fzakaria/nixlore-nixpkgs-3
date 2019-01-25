From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon DE: volume get's turned up to max randomly
Date: Fri, 25 Jan 2019 22:04:56 +0000
Message-ID: <54594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54594
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I was watching embedded youtube videos with epiphany.

It's reproducible, that the system volume is turned up when i reload the page and start play the video again. Sometimes even while the video is playing.

See video: https://youtu.be/Skl1Gf8RCCw

I started wingpanel with `G_MESSAGES_DEBUG=all wingpanel` and see this actions:

```
** (.wingpanel-wrapped_:25977): DEBUG: 22:54:08.486: Volume-control.vala:656: Setting volume to 0.935013 for profile -1 because 0
** (.wingpanel-wrapped_:25977): DEBUG: 22:54:08.487: Volume-control.vala:656: Setting volume to 0.935013 for profile -1 because 3
```

That looks similar to my action when i manually set this to about 20%:

```
** (.wingpanel-wrapped_:25977): DEBUG: 22:53:46.832: Volume-control.vala:656: Setting volume to 0.194626 for profile -1 because 0
** (.wingpanel-wrapped_:25977): DEBUG: 22:53:46.832: Volume-control.vala:656: Setting volume to 0.194626 for profile -1 because 3
```

### Steps to reproduce

0. turn volume to 20%
1. open epiphany
2. open for example https://engineers.sg/video/p-p-pretty-easy-privacy-making-privacy-the-default-for-everyone-sva-fossasia-summit-2017--1630
3. play video
4. reload page
5. play again
6. volume is at 100%

## Technical details

System rebuild from PR https://github.com/NixOS/nixpkgs/pull/48637

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.16, NixOS, 19.03.git.8291376 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-18.09.1829.0396345b794, nixos-hardware, nixos-unstable-19.03pre164715.201d739b0ff"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54594
