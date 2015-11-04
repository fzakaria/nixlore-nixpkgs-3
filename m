From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network Manager vs wpa_supplicant
Date: Wed, 04 Nov 2015 11:34:06 +0000
Message-ID: <10804.c153694119@nixpkgs.nixlore.dev>
In-Reply-To: <10804@nixpkgs.nixlore.dev>
References: <10804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10804#issuecomment-153694119
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I'ved made some progress.

On Ubuntu 15.10 live CD boot. I can do this:

```
# sudo -i
# wpa_cli -i wlp6s0
> scan
> scan_results
> add_network
> set_network 0 ssid "MYSSID"
> set_network 0 psk "passphrase"
> enable_network 0
```

And it actually works. It associated with the AP, waiting for IP address assignment. 

While on NixOS live CD boot using BIOS on everything:

```
# start display-manager
# wpa_cli -i wlp6s0
> ....
```

I cannot do anything because it says it cannot connect to wpa_supplicant.

This is probably because, there's no sockets available in `/run` or `/var/run` with regards to `wpa_supplicant`. In fact `systemctl status wpa_supplicant.service` shows that it is not running. That it's stuck on `activating (start)`, and has not finished. It has a grey dot too, while in Ubuntu, running the same thing shows a green dot.

Is this by design? Basically the `wpa_supplicant.service` does not actually run or cannot finish "starting" and setup the sockets that allow `wpa_cli` to connect and interact with it.
