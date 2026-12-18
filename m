From: "novmar" <novmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/jitsi-meet: Prosody loads modules removed from jitsi-meet-prosody (speakerstats, av_moderation, room_metadata, conference_duration_component) and pubsub fails on Prosody 13
Date: Fri, 18 Dec 2026 20:19:39 +0000
Message-ID: <604382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604382
X-GitHub-Login: novmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218201939.hYgPZMM3XdK0uE0kq-A1P4bjER8sGQOXaBmYcz-8zAg@z>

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
modulemanager: Error initializing module 'pubsub' on 'meet.example.org': Pubsub should be loaded as a component, please see https://prosody.im/doc/modules/mod_pubsub
modulemanager: Unable to load module 'speakerstats': .../mod_speakerstats/mod_speakerstats.lua: No such file or directory
modulemanager: Unable to load module 'av_moderation': .../mod_av_moderation/mod_av_moderation.lua: No such file or directory
modulemanager: Unable to load module 'room_metadata': .../mod_room_metadata/mod_room_metadata.lua: No such file or directory
modulemanager: Unable to load module 'conference_duration_component': .../mod_conference_duration_component/...: No such file or directory
```

Upstream reference config:
https://github.com/jitsi/jitsi-meet/blob/9442/doc/debian/jitsi-meet-prosody/prosody.cfg.lua-jvb.example

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604382
