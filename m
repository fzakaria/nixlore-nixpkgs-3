From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/acme: Fix allowKeysForGroup not applying immediately
Date: Sat, 26 Oct 2019 22:56:03 +0000
Message-ID: <72056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72056
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Previously setting `allowKeysForGroup = true; group = "foo"` would not
apply the group permission change of the certificates until the service
gets restarted. This commit fixes this by making systemd restart the
service every time it changes.

Note that applying this commit to a system with an already running acme
systemd service doesn't fix this immediately and you still need to wait
for the next refresh (or call `systemctl restart acme-<domain>`). Once
everybody's service has restarted once this should be a problem of the
past.

Fixes https://github.com/NixOS/nixpkgs/issues/48845, which I think has been broken since the introduction of the option in https://github.com/NixOS/nixpkgs/pull/12283

Ping @tmplt @arianvp @abbradar

###### Things done

- [x] Tested it by first using `enableACME` on a new domain without `allowKeysForGroup`. Then rebuilding with the option and checking that the directory has the correct group permissions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72056
base-commit: 4c0afa17702c32f40c70482bd16e47b37b30214e
