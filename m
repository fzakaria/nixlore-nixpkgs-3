From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Remove upstart layer
Date: Thu, 07 Jan 2016 06:51:35 +0000
Message-ID: <12198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12198
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes the obsolete layer for backward compat with old `jobs.*` services.

I tried to convert everything keeping the same behaviour by trying to understand the wrapper module which had been in place, please review that.

I removed `services.gvpe.{start,stop}On` options as these used upstart specific syntax.

I removed the fuppes package and service as they were marked as broken or commented in the module-list

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12198
base-commit: d89454bb79d2495df903fc91d8c7a74ebdcc9cc3
