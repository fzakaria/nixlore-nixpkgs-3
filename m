From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrandrHeads could use an option to designate primary monitor
Date: Mon, 14 Mar 2016 07:35:31 +0000
Message-ID: <7463.c196183566@nixpkgs.nixlore.dev>
In-Reply-To: <7463@nixpkgs.nixlore.dev>
References: <7463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7463#issuecomment-196183566
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually upon thinking about this more. It would be more scalable to do it this way:

```
                # builtins.attrNames { DP-0 = ""; } = [ "DP-0" ];
                # builtins.attrValues { DP-0 = "Option ..."; } = [ "Option ..." ];
                xrandrHeads = {
                    DP-0 =  ''
                        Option "Primary" "true"
                    '';
                    HDMI-0 = "";
                };
```

That way, we can have section configuration for every head in Xrandr.

And I can use the 2 above functions to and zip them together when deploying to `xrandrMonitorSections`.
