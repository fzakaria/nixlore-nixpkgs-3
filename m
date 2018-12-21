From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: matrix-synapse wants prometheus-client < 0.4.0, we have 0.4.2 on master branch
Date: Fri, 21 Dec 2018 13:04:38 +0000
Message-ID: <52621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52621
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The freshest currently released upstream Matrix Synapse version is 0.34.0 (we have 0.33.9), and it still wants `prometheus-client` with version `<0.4.0`. We currently have exactly one version of `pythonPackages.prometheus_client`, and it is `0.4.2`. What would be the best way for updating `matrix-synapse`? A privately cloned `prometheus-client` expression (which will probably then fall even more out of date than needed, but Matrix seems to still support quite old versions anyway)? Or should I try to remove the constraint and see if something clearly breaks?

@FRidh I am not fully sure from reading NixOS/RFCs#24 which option is better.

### Steps to reproduce

`nix build matrix-synapse`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52621
