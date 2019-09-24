From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: {standard, lib, doc}: What the hell is happening with `priority` properties
Date: Tue, 24 Sep 2019 20:04:52 +0000
Message-ID: <69377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69377
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

_(in the hall of opera many things placed and lay in its wast space, couple of people appear)_
- _(the scholar says)_ ... So, we have:
https://github.com/NixOS/nix/blob/84de8210040580ce7189332b43038d52c56a9689/doc/manual/command-ref/nix-env.xml#L337-L344

_(scholar continues)_ ... so default `priority` for things is `0`, and values of priorities are inverse to the level of priority. So we use reverse logic and for us `0 > 100`, I got accustomed to seeing such things, especially in medieval period.

 - _(the knowledgeable person)_ But also remember that:

https://github.com/NixOS/nixpkgs/blob/a7bf8161fa834a602278c15fcbdd955656b3aed8/lib/modules.nix#L519

for less default settings, they have priority `1000`. Ok?

- But, wait _(says Deus ex machina from the cloud appeared from the nowhere in the middle of the room near them)_:

https://github.com/NixOS/nixpkgs/blob/a7bf8161fa834a602278c15fcbdd955656b3aed8/lib/modules.nix#L535-L536

_(and Deus ex machina quickly changes all things to have the default priority of `100`)._

- But, wait. _(says scholar to disappearing Deus ex machina)_:
https://github.com/NixOS/nixpkgs/blob/a7bf8161fa834a602278c15fcbdd955656b3aed8/doc/meta.xml#L203
... `10` is said to be a low `priority`, while it is higher priority to `100`, (since `10 > 100` - please remember that). What should we do!?

- Do nothing!, I only appeared to change all things, and not to do documentations in manual _(says Deus ex machina disappearing)_

- _(scolar & the knowledgeable people)_ Well, anyway. What we do now?

_... (silence is being silent in the air)_

_(sudden roar & rushing from the darkness of the balcony of the 2nd tier)_
  - Nobody expects the Spanish Inquisition! All `priorities` now are always ignored by decree https://github.com/NixOS/nixpkgs/issues/7425 & and at the same time by the `buildEnv` all your default `priorities` are long ago should be `5` - deal with that: https://github.com/NixOS/nixpkgs/blob/a7bf8161fa834a602278c15fcbdd955656b3aed8/pkgs/build-support/buildenv/default.nix#L53-L71

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69377
