From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrandrHeads could use an option to designate primary monitor
Date: Mon, 14 Mar 2016 07:19:43 +0000
Message-ID: <7463.c196177477@nixpkgs.nixlore.dev>
In-Reply-To: <7463@nixpkgs.nixlore.dev>
References: <7463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7463#issuecomment-196177477
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm Setting with `services.xserver.monitorSection` does not work in conjunction with `xrandrHeads`, as it adds the primary option to `Monitor[0]` and `Monitor[0]` seems to have no relationship with the extra monitor sections added by `${xrandrMonitorSections}`. Which is when it actually matters to have a primary option for a given monitor. The `xrandrHeads` option needs to be changed to allow one to specify that one of them is the primary monitor.
