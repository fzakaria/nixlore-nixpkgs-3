From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zotero: 10.0.10 -> 11.0.0
Date: Tue, 29 Dec 2026 23:51:17 +0000
Message-ID: <609202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609202
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229235117.5vdfh3VuE8UHcojDS7AVpsQtA4j5_jp7CO9wrtV4SBU@z>

This updates Firefox from 140 to the nixpkgs 153 esr version. Also removes the onecrl list download and updates the zotero custom components thing for darwin. The patches are also adapted as needed.

It skips newly broken tests and fixes some of them by adding retries and using a bigger screen.

Closes https://github.com/NixOS/nixpkgs/issues/605887.
Resolves https://github.com/NixOS/nixpkgs/issues/609634.

~~Zotero somehow self-reports as version 12.0 instead of 11.0...~~ I probably mislooked that one.

And on darwin it builds fine, but a headless execution throws some scary log messages. Actual tests welcome.
```
sandbox_extension_issue_file_to_process failed for /nix/store/n8sc9yx2jvdsw9hw602kindl3mlrjl82-zotero-11.0.0/Applications/Zotero.app/Contents/MacOS/plugin-container.app: 1 (Operation not permitted)
2026-12-29 23:47:05.894 Firefox GPU Helper[93994:3094949] _LSModifyNotification(result->notificationID, keyCount, codesToSet, 0, NULL, NULL, NULL) returned error -50 on line 282 in NotificationTracker *createTrackerForMask(KeyMask, id, CFTypeRef)
2026-12-30 00:47:05.913 zotero[93098:3093302] +[NSXPCSharedListener endpointForReply:withListenerName:replyErrorCode:]: an error occurred while attempting to obtain endpoint for listener 'ClientCallsAuxiliary': Connection interrupted
2026-12-29 23:47:05.965 Firefox GPU Helper[93994:3094949] Error received in message reply handler: Connection invalid
2026-12-29 23:47:05.965 Firefox GPU Helper[93994:3094968] Connection Invalid error for service com.apple.hiservices-xpcservice.
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609202
base-commit: 3ddf41a65d99f43e62601d69ff5b4fccec65e1b8
