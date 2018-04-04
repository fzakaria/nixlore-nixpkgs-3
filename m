From: "rbrewer123" <rbrewer123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox appliance: make /etc/nixos files mimic a fresh install
Date: Wed, 04 Apr 2018 13:15:50 +0000
Message-ID: <38429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38429
X-GitHub-Login: rbrewer123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The 17.09 virtualbox appliance `/etc/nixos/configuration.nix` contains just an import, with no comments and no `hardware-configuration.nix` at all. As installing the appliance is a common way for new users to try out NixOS, I suggest making `/etc/nixos` contain a full `configuration.nix` and `hardware-configuration.nix` as if a normal install were done. This allows new users to more easily build up a configuration and reuse it in a "real" install.

### Further background

As a new user, I installed the 17.09 virtualbox appliance to get a feel for NixOS and start building up a `configuration.nix` before installing on real hardware. However, I soon realized the `/etc/nixos/configuration.nix` difference described above. It was difficult to find where the imported files actually lived on the system, and I didn't even have `vi` available. Eventually, I did a "normal" install inside a virtualbox VM and things made much more sense. The default `configuration.nix` has nice comments and I was able to find bits of configuration via google to get going. I've now installed on a laptop for further use.


### Steps to reproduce

Install 17.09 virtualbox appliance. Look at files in `/etc/nixos`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38429
