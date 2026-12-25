From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/frigate: restore proxy_http_version 1.1 in nginx proxy settings
Date: Fri, 25 Dec 2026 01:45:27 +0000
Message-ID: <607103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607103
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225014527.zAF9rWP97ZLQBJzUQUCllqOmhG4C519QvmxQPgeoE7U@z>

Restores `proxy_http_version 1.1;` in `nginxProxySettings`, matching upstream Frigate's [`docker/main/rootfs/usr/local/nginx/conf/proxy.conf`](https://github.com/blakeblackshear/frigate/blob/dev/docker/main/rootfs/usr/local/nginx/conf/proxy.conf).

### Background

- Commit `6cdb672e470c` (#602096, `nixos/frigate: resolve GHSA-mfpr-ww27-42p4`) removed `proxyWebsockets = true` from `/ws`, `/live/jsmpeg`, `/live/mse/api/ws`, `/live/webrtc/api/ws`, and `/api/go2rtc/webrtc` to replace the upgrade headers with `$frigate_forward_upgrade` / `$frigate_forward_connection`.
- Commit `8496476c9487` (#603446, `nixos/frigate: fix nginx upstream references`) fixed the `map` regex to match `frigate-*`, but `proxy_http_version 1.1;` (previously emitted by `proxyWebsockets = true`) was not restored.
- Because nginx defaults `proxy_http_version` to `1.0`, `go2rtc` rejects WebSocket upgrades to `/live/mse/api/ws` and `/live/webrtc/api/ws` with `400 Bad Request` (`websocket: invalid HTTP request`), breaking live MSE/WebRTC camera detail streams.
- Both #602096 and #603446 were backported to `release-26.11` (#603453), so this fix likely needs a `release-26.11` backport as well.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607103
base-commit: 9e4891880d2370e659509e32c8e5c2295bc96e22
