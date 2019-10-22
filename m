From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.magic-wormhole-transit-relay: 0.1.2 -> 0.2.1
Date: Tue, 22 Oct 2019 16:35:10 +0000
Message-ID: <71690.r305347888@nixpkgs.nixlore.dev>
In-Reply-To: <71690@nixpkgs.nixlore.dev>
References: <71690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71690#pullrequestreview-305347888
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (4 broken on master)
diff LGTM
gnome-keysing and magic-wormhole still seem to work

```
[4 built (4 failed), 60 copied (31.2 MiB), 6.0 MiB DL]
error: build of '/nix/store/r8ansrhvciylsy67l5f0fzkn6426gkcz-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71690
4 package failed to build:
python27Packages.magic-wormhole python27Packages.magic-wormhole-transit-relay python38Packages.magic-wormhole python38Packages.magic-wormhole-transit-relay

3 package were build:
gnome-keysign magic-wormhole python37Packages.magic-wormhole-transit-relay
```
```
[09:27:12] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix build -f . --keep-going python27Packages.magic-wormhole python27Packages.magic-wormhole-transit-relay python38Packages.magic-wormhole python38Packages.magic-wormhole-transit-relay
...
[0 built (4 failed), 1 copied (0.0 MiB), 0.0 MiB DL]
error: build of '/nix/store/774aw0wfladblfw9aryvn8z9r27y3p4s-python2.7-magic-wormhole-0.11.2.drv', '/nix/store/a3pv7ma07gah99dydy64drzyhng2y0fs-python3.8-magic-wormhole-transit-relay-0.1.2.drv', '/nix/store/al68wdccl7xfisq0y9q0mq5l6d27h55d-python3.8-magic-wormhole-0.11.2.drv', '/nix/store/c9rbz0hmq6h2zzkf4p3kzr32m5g004a4-python2.7-magic-wormhole-transit-relay-0.1.2.drv' failed
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
