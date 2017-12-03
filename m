From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Do not include helper packages in GNOME closures
Date: Sun, 03 Dec 2017 23:23:47 +0000
Message-ID: <32293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32293
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `wrapGAppsHook` adds every interesting directory of every dependency to the path, even when the dependency is only needed during build. For example, the binaries of `appstream-glib` or `gobjectIntrospection` are often used during build but the resulting closure does not need to include them. We need to split out a `bin` output for such tools.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32293
