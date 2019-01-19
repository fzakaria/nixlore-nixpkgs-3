From: "majewsky" <majewsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: consul: cluster encryption key ends up in world-readable /nix/store
Date: Sat, 19 Jan 2019 19:44:27 +0000
Message-ID: <54334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54334
X-GitHub-Login: majewsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consul's configuration has the field `encrypt` where an encryption key can be given ([upstream documentation](https://www.consul.io/docs/agent/options.html#_encrypt)). This key can be given in `configuration.nix` as `services.consul.extraConfig.encrypt`, but this causes the key to end up in the `/nix/store`, as described in great detail in #24288. Following the mitigation suggested in there, there should be an option (e.g. `services.consul.encryptionKeyFile`) which allows to store the secret key in a not-world-readable file.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54334
