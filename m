From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow boot due to dhcpcd (tracking issue)
Date: Wed, 26 Aug 2020 17:28:06 +0000
Message-ID: <60900.c681018789@nixpkgs.nixlore.dev>
In-Reply-To: <60900@nixpkgs.nixlore.dev>
References: <60900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60900#issuecomment-681018789
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing an issue like this, but I'm having trouble following the history a little bit. My understanding is that `dhcpd` used to delay `network.target` when it should have been delaying `network-online.target`, but that this was fixed in #64621.

I don't use `systemd` to launch my window manager, so I'm investigateding `systemd-user-sessions.service`. Based on `systemd-analyze critical-chain systemd-user-sessions.service`, I think the issue is that `network-addresses-wlan0.service` is blocking `network.target` when, like `dhcpd`, it should be blocking `network-online.target`.

```
systemd-user-sessions.service +30ms
└─network.target @1min 31.201s
  └─network-local-commands.service @1min 31.165s +22ms
    └─network-setup.service @1min 30.895s +238ms
      └─network-addresses-wlan0.service @6.823s +94ms
        └─network-pre.target @6.799s
          └─resolvconf.service @6.529s +256ms
            └─basic.target @6.394s
              └─sockets.target @6.378s
                └─nix-daemon.socket @6.376s
                  └─sysinit.target @6.304s
                    └─systemd-timesyncd.service @5.992s +309ms
                      └─systemd-tmpfiles-setup.service @5.882s +84ms
                        └─local-fs.target @5.859s
                          └─home.mount @5.430s +412ms
                            └─local-fs-pre.target @5.403s
                              └─systemd-tmpfiles-setup-dev.service @955ms +75ms
                                └─kmod-static-nodes.service @821ms +101ms
                                  └─systemd-journald.socket @758ms
                                    └─system.slice @558ms
                                      └─-.slice @558ms
```

So the actual issue is that `network-setup.service` has to run `before` `network.target`, but this should be changed to `network-online.target`?
