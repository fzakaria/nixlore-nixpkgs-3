From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openvpn: document how to import an external config
Date: Tue, 17 Jul 2018 15:38:34 +0000
Message-ID: <43676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43676
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Rationale
1. Increases ease of use when the config is already present as a file, which is a common case:
     `configFile = ./foo.ovpn`
     versus
     `config = builtins.readFile ./foo.ovpn`

2. Practical for building mutable services that allow changing the config without rebuilding NixOS:
   `configFile = "/etc/my-mutable.ovpn"`


###### Things done

- Built on platform(s)
   - [x] NixOS
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43676
base-commit: 65d209811a8886485c67e4b842f3a1e29b521da1
