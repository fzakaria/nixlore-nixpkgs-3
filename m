From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkd cannot match interface types
Date: Wed, 25 Sep 2019 17:57:22 +0000
Message-ID: <49534.c535138609@nixpkgs.nixlore.dev>
In-Reply-To: <49534@nixpkgs.nixlore.dev>
References: <49534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49534#issuecomment-535138609
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp For completeness I also tested this with plain `ve-` interfaces on the host with networkd:

```
● 29: ve-foo
             Link File: /nix/store/ag67dibj50z39rw1sr39zjd0dx6zcf2d-systemd-243/lib/systemd/network/99-default.link
          Network File: /nix/store/ag67dibj50z39rw1sr39zjd0dx6zcf2d-systemd-243/lib/systemd/network/80-container-ve.network
                  Type: ether
                 State: routable (configured)
                Driver: veth
            HW Address: 02:2d:19:52:30:a4
                   MTU: 1500 (min: 68, max: 65535)
  Queue Length (Tx/Rx): 1/1
      Auto negotiation: no
                 Speed: 10Gbps
                Duplex: full
                  Port: tp
               Address: 192.168.7.177
                        169.254.95.164
                        fe80::2d:19ff:fe52:30a4
          Connected To: foo on port host0
```

Yet this does not solve this whole mess completely, in particular not @johnalotoski's problem which is clearly related.

@johnalotoski After reviewing your extensive debug logs (thanks a lot!), I'm hoping that we just have to ship the updated `80-net-setup-link.rules` to let udev do it's magic again without networkd enabled (which is exactly your case, not what @arianvp did above). I'm not yet sure what that magic might be and what exactly changed in udev.

I'll try to reproduce that in a NixOS test and will open a PR with the change for you to test. This is clearly something we have to fix for 19.09.

@arianvp This is BTW also somewhat related to our predictable ifnames in initrd fix where we had to resort to include all udev rules in the initrd (and `80-net-setup-link.rules` in particular). That commit is not on master yet: 7da962d31b9113f16161510909a66a397dad91fc.
