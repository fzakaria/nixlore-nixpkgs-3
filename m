From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spideroak-7.0.1 no longer builds
Date: Thu, 22 Mar 2018 15:45:33 +0000
Message-ID: <37629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37629
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing spideroak-7.0.1 fails with a sha256 error.

The problem is that the spideroak website now has a link that downloads only the current version which recently got bumped to 7.1.0.  Prior to the 7.0.1, you could encode the version in the url to get a specific version.

Current URL (can't tell what version you get)
```
https://spideroak.com/release/spideroak/slack_tar_x86_64
```

Old URL (can pick version, but no longer works for 7.x.y)
```
https://spideroak.com/getbuild?platform=slackware&arch=x64&version=6.1.9
```

I'm going to poke the spideroak people about this issue and report what I find.



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3194.edf1079d43f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre131327.0e7c9b32817, unstable-18.03pre130569.7a04c2ca296"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

Tagging @neilmayhew and @lloydhazlett since they've recently worked on this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37629
