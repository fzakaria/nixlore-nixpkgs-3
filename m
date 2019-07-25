From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services/unifi: http://localhost:8443 returns invalid response, binary string
Date: Thu, 25 Jul 2019 19:56:48 +0000
Message-ID: <65389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65389
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure if this is a UniFi bug or a nixpkgs bug; I do not have access to another system to test.

**Describe the bug**
Entering `http://localhost:8443` for a UniFi controller service with default settings returns a binary string instead of the expected control panel. `https://localhost:8443` works, however.

**To Reproduce**
Steps to reproduce the behavior:
1. Add `services.unifi.enable = true;` to your system's configuration and rebuild.
2. Try to access `http://localhost:8443`, alt.:
```
$ curl -s http://localhost:8443 --output - | xxd
00000000: 1503 0300 0202 0a                        .......
```

**Expected behavior**
I should be presented with the control panel, or be redirected to the `https` URL.

**Metadata**
`system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.2.2, channels(root): "nixos-19.03.173165.55b8860aa20, nixos-hardware", channels(tmplt): "nixos-19.03.173165.55b8860aa20", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65389
