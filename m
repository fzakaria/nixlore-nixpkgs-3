From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos module for accepting licenses
Date: Thu, 13 Aug 2015 13:10:00 +0000
Message-ID: <9234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9234
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A general module where nixpkgs related licenses can be accepted.
The module also helps to documents the available options.

For example, the "allowUnfree" nixpkgs option can now be accepted
by the following configuration in the "nixos/configuration.nix".
  nixpkgs = {
    licenses = {
      allowUnfree = true;
    };
  };

The module also fixes the issue of passing "allowUnfree=true" to
the i686 package tree within x86_64 systems.

NOTE: The module only affects the evaluation of the system wide
      configuration. User initiated "nix-env" commands are not in-
      fluenced. A future "nixuser" program will take care of that.

As an example, the installation of oraclejdk is handled by the new
module.
The license of the oraclejdk{7,7psu,8} packages have been changed
to the "Oracle Binary Code License Agreement for the Java SE Platform
Products and JavaFX". The packages can now only be installed once the
license is accepted, e.g., within the "nixos/modules/misc/licenses.nix"
module.
To accept the license for nixos system wide evaluations, the following can
be added to the nixos/configuration.nix file:
  nixpkgs = {
    licenses = {
      oracleBinaryCodeLicenseForJava = "accept";
    };
  };

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9234
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
