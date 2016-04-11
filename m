From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unixODBCDrivers: fix broken module invocation
Date: Mon, 11 Apr 2016 13:44:26 +0000
Message-ID: <14598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14598
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

environment.unixODBCDrivers was broken, because the type was `package`,
but the drivers were attrsets that looked like this:
```
{ ini = "…"; deriv = <derivation>; }
```
Keep the module type, but move the .inis into `passthru`.

Remove `psqlng`, which has been broken since 2008 and was
never finished.

unixODBCDrivers.mysql is broken.

Tested by inserting all available packages in `unixODBCDrivers` and
rebuilding.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14598
base-commit: e8b3532d26c15f308c4b597128da8b3b9554e932
