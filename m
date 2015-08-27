From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] syncthing: fixed service to follow correct defaults and additional configurability
Date: Thu, 27 Aug 2015 14:28:40 +0000
Message-ID: <9477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9477
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed a few things with the syncthing service:
- the config home is not set to `${dataDir}/.synchting` anymore because it forces users to store stuff into a `.syncthing` directory which also makes impossible to follow syncthing's default behavior of using `~/.config/syncthing`
- use `-no-browser` so syncthing doesn't even try to start the browser
- set `dataDir` to `~/.config/syncthing` because that's syncthing's default setting
- change `dataDir`'s description to match actual behavior: syncthing doesn't store the actual shared data there, only configuration files and keys
- remove `preStart` hook because it's not needed, syncthing figures it out on its own

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9477
base-commit: ccd0b231c3cc8a5c1505e25119714188847eeaa7
