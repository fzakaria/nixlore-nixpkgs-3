From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Respect settings from ~/.pam_environment
Date: Thu, 04 Jun 2015 16:34:20 +0000
Message-ID: <8177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8177
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file `~/.pam_environment` is convenient way to control environment variables because it gets used regardless of how the user session is initiated: you don't have to repeat yourself across `.bash_profile`, `.bashrc`, `.xsessionrc`, etc. Unfortunately, anything you set in this file gets trampled by /etc/profile when it sources `/nix/store/set-environment`. Please have this script check whether the environment variables it controls are already set, and if so leave them alone.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8177
