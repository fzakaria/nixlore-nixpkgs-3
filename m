From: "novmar" <novmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/jitsi-meet: drop prosody modules removed upstream
Date: Fri, 18 Dec 2026 21:18:25 +0000
Message-ID: <604412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604412
X-GitHub-Login: novmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218211825._-j2Lw2RgSfSEGVfj13P60-bympQheCD8J2udwJjPa4@z>

Fixes #604382

Jitsi renamed its plugins and the default configuration no longer contains `speakerstats`, `av_moderation`, `room_metadata`; instead it uses `speakerstats_component`,
`av_moderation_component`, `room_metadata_component`.
`conference_duration_component` was removed, upstream uses the existing `conference_duration` module.
The `pubsub` module must not be loaded globally, Prosody 13 only allows it as a component.
Written by hand, machine translated, found with the help of an LLM.

Original (Czech):
Jitsi přejmenovalo doplňky a defaultní konfigurace už nemá `speakerstats`, `av_moderation`, `room_metadata`, ale místo toho používá `speakerstats_component`,
`av_moderation_component`, `room_metadata_component`.
`conference_duration_component` byl zrušen, upstream používá existující modul `conference_duration`
Modul `pubsub` se nesmí načítat globálně, Prosody 13 ho povoluje jen jako komponentu.
Psáno ručně, strojově přeloženo, nalezeno pomocí LLM.

Prosody log:
```
modulemanager: Error initializing module 'pubsub' on 'server': Pubsub should be loaded as a component, please see https://prosody.im/doc/modules/mod_pubsub
modulemanager: Unable to load module 'av_moderation': .../mod_av_moderation/mod_av_moderation.lua: No such file or directory
modulemanager: Unable to load module 'conference_duration_component': .../mod_conference_duration_component/mod_conference_duration_component.lua: No such file or directory
modulemanager: Unable to load module 'room_metadata': .../mod_room_metadata/mod_room_metadata.lua: No such file or directory
modulemanager: Unable to load module 'speakerstats': .../mod_speakerstats/mod_speakerstats.lua: No such file or directory
```

Upstream reference config:
https://github.com/jitsi/jitsi-meet/blob/9442/doc/debian/jitsi-meet-prosody/prosody.cfg.lua-jvb.example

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
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604412
base-commit: 28679c488ccdfdd4a664a8011454f5c310be71b0
