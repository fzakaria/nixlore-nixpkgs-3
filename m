From: "XA21X" <XA21X@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.enable: udhcpc does only three retries, logic finicky
Date: Sun, 29 Jan 2023 05:15:12 +0000
Message-ID: <41012.c1407564592@nixpkgs.nixlore.dev>
In-Reply-To: <41012@nixpkgs.nixlore.dev>
References: <41012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41012#issuecomment-1407564592
X-GitHub-Login: XA21X
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this after moving a server from home to a business UniFi network. It remained unreachable after three reboot attempts.

Fix that worked for me:

```
boot.initrd.network.udhcpc.extraArgs = [ "--timeout 5 --tryagain 20 --background" ];
```

_Extend timeout from the default 3 seconds to 5. Run in background if the first attempt fails, and try again every 20 seconds._

Tested by unplugging the network cable; waiting for the initial attempt to fail; re-plugging, and a successful SSH to the server.
