From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add the tool "nixos-typecheck" that can check an option declaration to:
Date: Tue, 01 Mar 2016 22:25:07 +0000
Message-ID: <13607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13607
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the tool "nixos-typecheck" that can check an option declaration to:

Enforce that an option declaration has a "defaultText" if and only if the
type of the option derives from "package", "packageSet" or "nixpkgsConfig"
and if a "default" attribute is defined.

Enforce that the value of the "example" attribute is wrapped with "literalExample"
if the type of the option derives from "package", "packageSet" or "nixpkgsConfig".

Warn if a "defaultText" is defined in an option declaration if the type of
the option does not derive from "package", "packageSet" or "nixpkgsConfig".

Warn if no "type" is defined in an option declaration.

Remove all errors that were found by "nixos-typecheck".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13607
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
