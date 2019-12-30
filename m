From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/transmission: fix from where service loads config
Date: Mon, 30 Dec 2019 15:09:34 +0000
Message-ID: <76701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76701
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Why

Currently if you specify `home` to be someplace else than `~/` for `user` then Transmissions always attempts to load the config from the default location which is `$HOME/.config/transmission-daemon` based on documentation:
https://github.com/transmission/transmission/wiki/Configuration-Files

Which means that the changes done to the config under `settingsDir` in `ExecPreStart` have no effect because they are modifying a file that is never loaded.

### Changes

I've added an explicit `--config-dir ${settingsDir}` to make sure that Transmission loads the correct config file even when `home` is changed.

### Notify maintainers

cc @edolstra @bjornfor @thoughtpolice @coreyoconnor

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76701
base-commit: de4b7d51e9ed1430bef786c02bdb03a054ba17d6
