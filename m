From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [WIP]: PostgreSQL declarative databases
Date: Thu, 31 Oct 2019 13:31:01 +0000
Message-ID: <72365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72365
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently a prototype for declarative databases for the `services.postgresql` module: the `services.postgresql.ensureDatabases` option currently leaves databases behind when they're removed from the list. This instead removes them when they're remove from the list. It also adds additional functionality to the `services.postgresql.ensureDatabases` option, so that owner and extensions can be specified; these, along with `services.postgresql.ensureUsers` should be made properly declarative in the future if we decide to go this route.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72365
base-commit: ec40f895b971059a521347908fcd2bae1e92a678
