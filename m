From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/xserver:_Changed_xrandrHeads_to_support_c?= =?utf-8?q?orresponding_monitor_s=E2=80=A6?=
Date: Tue, 15 Mar 2016 07:32:05 +0000
Message-ID: <13916.c196702611@nixpkgs.nixlore.dev>
In-Reply-To: <13916@nixpkgs.nixlore.dev>
References: <13916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13916#issuecomment-196702611
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig 

It is done. The configuration is now fully backwards compatible. Along with an automatic setting of the primary option if none is set. Also primary option is unique, so the last setting of primary overrides first setting of primary.

Please review and merge.

Also note I wanted to have optional submodule options, by setting a default for the submodule types, but I tried it, and it didn't work. Even when submodule members have `default`, when using them to rebuild, nix still complains about missing parameters. Might be something that hasn't been implemented yet though. For now, it's not that bad.

Use it like:

```
xrandrHeads = [ { output = "DP-0"; primary = true; monitorConfig = ""; } "HDMI-0" ];
```
