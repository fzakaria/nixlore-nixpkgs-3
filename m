From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container terminate doesn't terminate systemd in container, container hangs
Date: Sun, 10 Dec 2017 22:47:19 +0000
Message-ID: <32551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32551
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When run `nixos-container terminate` on my container, the container doesn't shut down properly.

It hangs with the following processes:

```
● container@container--0.service - Container 'container--0'
   Loaded: loaded (/nix/store/a5jrx6k6npg3kzw38xzy6axbwbalf65l-unit-container-.service/container@.service; linked; vendor preset: enabled)
   Active: deactivating (stop-sigterm) since Sun 2017-12-10 22:39:10 UTC; 35s ago
  Process: 26013 ExecStop=/nix/store/2gvqfz4hwvdii722738sxk5az9f59s0a-unit-script/bin/container@-pre-stop (code=exited, status=0/SUCCESS)
 Main PID: 16886 (systemd-nspawn)
   Status: "Container running: Startup finished in 1.158s."
    Tasks: 3 (limit: 4915)
   CGroup: /system.slice/system-container.slice/container@container--0.service
           ├─16886 /nix/store/cd2r3b7j655vfdnvfwci71dn4yyaxa0p-systemd-234/bin/systemd-nspawn --keep-unit -M container--0 -D /var/lib/containers/container--0 --network-veth --notify-ready=yes --bind-ro=/nix/store --
           ├─16911 systemd
           └─18047 /nix/store/cd2r3b7j655vfdnvfwci71dn4yyaxa0p-systemd-234/lib/systemd/systemd-journald
```

See how there are only `systemd`, `systemd-nspawn` and `systemd-journald` left in the container, so I suspect it's a problem with what `nixos-container` does, as opposed to what I do in my container.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32551
