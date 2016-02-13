From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/grafana: unbreak and update to 2.6.0 (by cherry-picking from master)
Date: Sat, 13 Feb 2016 18:55:46 +0000
Message-ID: <12978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12978
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unbreaks the grafana service and updates grafana from 2.0.0-beta1 to 2.6.0 (on NixOS 15.09).

The unbreaking part can be made with a single line, but I figure we'd want to run latest stable by default. (Also, nobody seems to be running grafana on NixOS 15.09 except me, as it has been broken for a while. Since september last year?) I had a small dashboard defined with 2.0.0-beta1 that survived the upgrade. Grafana release notes mention several breaking changes between releases in the 2.x series though:

https://github.com/grafana/grafana/blob/master/CHANGELOG.md

Fixes https://github.com/NixOS/nixpkgs/issues/12970

CC @offlinehacker.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12978
base-commit: 104fde593d26c4497fec227aabf5d9bb84ef44de
