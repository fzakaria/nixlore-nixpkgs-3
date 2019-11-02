From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update systemd oneshot Restart warning on next systemd release
Date: Sat, 02 Nov 2019 01:52:35 +0000
Message-ID: <72515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72515
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently have this logic

https://github.com/NixOS/nixpkgs/blob/f2f36822ca740292f6005fe29e0fe2eddfb949c9/nixos/modules/system/boot/systemd.nix#L786-L787

that emits

```
trace: warning: Service ‘consulReady.service’ with ‘Type=oneshot’ must have ‘Restart=no’
```

if you have `Restart = "no"` on a `type = "oneshot"` service.

With the upstream change https://github.com/systemd/systemd/pull/13754 that restriction will be relaxed.

We should update the warning once that lands as part of the next systemd release.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72515
