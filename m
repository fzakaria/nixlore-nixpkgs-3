From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/xserver:_Changed_xrandrHeads_to_support_c?= =?utf-8?q?orresponding_monitor_s=E2=80=A6?=
Date: Sun, 20 Mar 2016 11:53:52 +0000
Message-ID: <13916.c198910932@nixpkgs.nixlore.dev>
In-Reply-To: <13916@nixpkgs.nixlore.dev>
References: <13916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13916#issuecomment-198910932
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While that other PR is brewing.

Consider this idea:

```
xrandrheads = [
    [ "DP-1"   "DP-0"  null                                    ]
    [ "HDMI-1" null    "DVI-0                                  ]
    [ null     "VGA-0" { output = "VGA-1"; primary = "true"; } ]
];
```

I can write code that deal with the 2D sparse matrix here, and arrange the monitor heads in that way. The only thing is that it would assume monitors are of the same resolution. But that would not be any different if we're only offering `leftOf`, `rightOf`, `above`, and `below`, because there's no pixel offset option. That being said, to allow more advanced configuration, one can just provide `monitorConfig`.

Furthermore, given that we are offering those specific options. Don't we also need to say that by default, there's no default `rightOf` configuration? I would not really understand how to default the monitors now if someone just give `[ "DP-1" "DP-2" ]`. Or if one of them had `rightOf` but the other didn't.
