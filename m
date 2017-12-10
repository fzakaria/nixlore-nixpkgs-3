From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container destroy terminates before container is destroyed
Date: Sun, 10 Dec 2017 20:05:28 +0000
Message-ID: <32545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32545
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-container destroy` currently issues a `machinectl terminate`, which is asynchronous. If a process in the container behaves badly and ignores shutdown, the container will in fact live on until systemd decides to send a SIGKILL (by default 90 seconds later).

At the same time, `nixos-container` deletes the entry in `/etc/containers/` immediately after issuing `machinectl terminate`.

As a result, `nixos-container` thinks the container is dead, while systemd thinks it's still alive and deactivating.

Apart from being confusing, this creates a bug for nixops, which calls `nixos-container`:

If during the 90 seconds, you try to deploy to a container again, nixops will use the same container name (e.g. `mycontainer--0`, where the index at the end seems to be the smallest index that doesn't exist in `/etc/containers/`), but fail to start because systemd claims that container still exists.

It seems a good way to fix that would be to either

1. make `nixos-container destroy` block until the container is actually destroyed
2. make `nixos-container destroy` block, but shorter (e.g. 5 seconds), then call `machinectl kill`
3. make whatever nixops calls to decide the next container index by querying systemd's information, not the the one from `nixos-container`

The first option seems like the cleanest -- I'd expect `destroy` to only terminate when it's really done.

The third option could be done in addition.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32545
