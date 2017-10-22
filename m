From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq fails to restart during nixos-rebuild switch
Date: Sun, 22 Oct 2017 22:29:55 +0000
Message-ID: <20863.c338514369@nixpkgs.nixlore.dev>
In-Reply-To: <20863@nixpkgs.nixlore.dev>
References: <20863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20863#issuecomment-338514369
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just took down my site.

After installing dnsmasq (I also did a couple other changes but none of them should be related to networking), my server stopped pinging and I had to reboot it via my hoster's (Hetzner) admin panel.

After reboot, I saw in `journalctl` that this had happened:

```
Oct 22 21:24:16 benaco-node-1 network-addresses-eth0-pre-stop[28194]: deleting 1.2.3.4/26...
Oct 22 21:24:16 benaco-node-1 systemd[1]: Stopped Address configuration of eth0.
```

I confirmed via the server's VGA port that the rest of NixOS was running fine, it apparently just had no IP address any more until the reboot.

Possibly related: #25455
