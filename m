From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager with L2TP and IPSec VPN is tricky to configure under sway, and sometimes doesn't work
Date: Sun, 12 Dec 2021 05:55:33 +0000
Message-ID: <64965.c991839786@nixpkgs.nixlore.dev>
In-Reply-To: <64965@nixpkgs.nixlore.dev>
References: <64965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64965#issuecomment-991839786
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still appears relevant in 21.11.

Adding this (as mentioned above) to my config appears to get an L2TP and IPSec VPN working with NetworkManager:

```nix
environment.etc."ipsec.secrets".text = ''
  include ipsec.d/ipsec.nm-l2tp.secrets
'';
```
