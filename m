From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/50] Remove KDE 4 desktop packages
Date: Sun, 19 Feb 2017 00:46:28 +0000
Message-ID: <22977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22977
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here I begin to remove the KDE 4 desktop packages.

Discussion period until 25 Feb 2017. To be announced on the mailing list.

The NixOS module for KDE 4 has already been removed. Relevant discussion is at #15866.

I have removed as many core packages as possible at this time. To facilitate this, I have removed third-party applications that depend on KDE 4 if I think they are unlikely to be updated. The remainder should be updated as soon as possible to remove the remaining KDE 4 libraries. The major offenders here are:

- Calligra
- Zanshin
- KDE Telepathy
- Amarok

In the process of removing core libraries, I discovered that we have not been keeping up-to-date on Nepomuk libraries. This happened because upstream bundles Nepomuk with kdelibs, but our builder was separating them. As a result, we had new kdelibs with old Nepomuk. It is possible there are undisclosed vulnerabilities with our old KDE 4 packages and users should be moved away from them as soon as possible.

ATTN: @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22977
base-commit: e2f837f7433e45a0bafe3ae8008cf41b5855ea29
