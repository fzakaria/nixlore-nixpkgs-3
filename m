From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Improvements for declarative nixos containers
Date: Thu, 19 Jun 2014 20:45:51 +0000
Message-ID: <3021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3021
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use unique service units for each container rather than using
  templates (`containers@xxx`) to work around reloading issues.
- Fix triggering of switching to new container configuration when
  the container's config has changed.
- Add new options: `macvlanInterface`, `macvlanAddress` and
  `macvlanPrefixLength` to enable a macvlan interface within the
  container (eth1).
- Do not force a veth pair to be created when `privateNetwork` is
  true (Sometimes you just want to isolate the container).
- veth pairs are now created only when `localAddress` or `hostAddress`
  are set.
- Add a `wantedBy` option so that you can control when the container
  unit should be started (defaults to `multi-user.target`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3021
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
