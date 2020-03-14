From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eog: fix broken shared-library path in typelib
Date: Sat, 14 Mar 2020 02:25:21 +0000
Message-ID: <82525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82525
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `gnome3.eog` package, the `Eog-3.0.gir` file links to an incorrect shared-library path. It points to `${eog}/lib` instead of ${eog}/lib/eog`.

We had a similar situation with GNOME Documents but there it does not seem to occur any more.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82525
