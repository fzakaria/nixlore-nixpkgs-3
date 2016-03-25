From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS user sockets: install section missing
Date: Fri, 25 Mar 2016 10:30:04 +0000
Message-ID: <14195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14195
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At 16.09pre78848.9549257 (Flounder)

The config:

```
    systemd.user.sockets.ipython = {
      wantedBy = [ "basic.target" ];
      listenStreams = [ "127.0.0.1:8888" ];
    };
```

This should generate a unit that have the WantedBy command so that it can be activated.

This is what's generated:

```
joelmo ~ $ systemctl --user cat ipython.socket 
# /nix/store/r9a7f5xajzph9iq685s7gj6wgdrzmjpx-unit-ipython.socket/ipython.socket
[Unit]

[Socket]

ListenStream=127.0.0.1:8888
```

The unit will get activated anyway and linked. I can check that under `/run/booted-system/etc/systemd/user/basic.target.wants` IPython exists. But sometimes the unit will fail to start. The install section is mostly wanted for debugging reasons.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14195
