From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firewall module doesn't support per interface port opening
Date: Mon, 04 Jun 2018 19:09:42 +0000
Message-ID: <41459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41459
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently if one opens port via `networking.firewall.allowedTCPPorts = [ 80 ];` it will open port on all interfaces, despite user may wish to have port open only on selected interfaces. Esp. needed if program listening to the port couldn't be limited to listen only on particular interfaces.

Here's my solution, feel free to create better one https://github.com/NixOS/nixpkgs/pull/41222 

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41459
