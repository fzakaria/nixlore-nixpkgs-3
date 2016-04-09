From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Shout: configure with attrs
Date: Sat, 09 Apr 2016 21:23:07 +0000
Message-ID: <14564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14564
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR allows to configure the Shout service by specifying a Nix attribute set in `config` as an alternative to the configuration file content in `configFile`.

Also, when `config` is used, the generated configuration file will merge the attribute set with the default Shout configuration, allowing to set in `config` only the attributes to change from the default configuration (unlike `configFile` that, when present, replaces the default configuration and must contain all the attributes).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14564
base-commit: 9a55b76db1a00dd735ab82b1c7c030ee6705ca89
