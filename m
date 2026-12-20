From: "Flesxka" <Flesxka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calamares: internet requirement check fails on https://cache.nixos.org/ despite working network (curl and ping succeed)
Date: Sun, 20 Dec 2026 19:34:42 +0000
Message-ID: <605178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605178
X-GitHub-Login: Flesxka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220193442.981B4NsHbu0acSQmCGCrt9UhEKymWZZfsEz6Bj_bhtc@z>

### Description
During NixOS installation from the graphical Live ISO, Calamares fails the `internet` requirement check on the Welcome screen with:
> `The system is not connected to the Internet.`

However, network connectivity, DNS, and HTTPS access to `https://cache.nixos.org/` all work fine from the terminal in the same Live session.

### Environment
- **Calamares version:** `3.4.2`
- **Qt version:** `6.12.1`
- **Extensions package:** `calamares-nixos-extensions-0.3.23`
- **NixOS ISO:** `nixos-graphical-26.11.2683.1a164748c5d5-x86_64-linux.iso`

### Steps to Reproduce
1. Boot the NixOS graphical Live ISO.
2. Connect to the network (in my case, wired Ethernet `Wired connection 1` became active after Wi-Fi disconnected).
3. Launch the NixOS Installer (Calamares).
4. Even after restarting Calamares (`sudo -E calamares -d`), the Welcome screen reports `internet` as `not-satisfied`.

### Actual Behavior / Logs
Debug output from `sudo -E calamares -d` shows the check targeting `https://cache.nixos.org/` failing:
```text
Got 5 requirement results from "welcome"
All requirements have been checked.
RequirementsModel::describe() const
Requirements model has 6 items
.. requirement 0 "storage" satisfied? true mandatory? true
.. requirement 1 "ram" satisfied? true mandatory? true
.. requirement 2 "power" satisfied? true mandatory? false
.. requirement 3 "internet" satisfied? false mandatory? true
.. requirement 4 "screen" satisfied? true mandatory? false
.. requirement 5 "partitions" satisfied? true mandatory? true
CheckerContainer::requirementsComplete(bool)
Requirements not satisfied 6 entries:
.. 3 "internet" not-satisfied mandatory? true
```

Meanwhile, from Konsole in the same session:
- `ping -c 3 nixos.org` succeeds (0% packet loss, ~61 ms avg).
- `ping -c 3 1.1.1.1` succeeds (0% packet loss, ~48 ms avg).
- `curl -v https://cache.nixos.org/` successfully connects over TLS (port 443) and returns the full HTML page.

### Workaround
Copying `/nix/store/...-calamares-nixos-extensions-0.3.23/etc/calamares` to `/tmp/calamares`, removing `- internet` from `modules/welcome.conf`, symlinking `qml/` and `branding/`, and running `sudo -E calamares -c /tmp/calamares -d` bypasses the block.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/605178
