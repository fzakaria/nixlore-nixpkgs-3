From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] anki: major refactor
Date: Sun, 27 Dec 2015 15:36:04 +0000
Message-ID: <11977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11977
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This refactoring changes a number of things:
- use system copies of Python libraries BeautifulSoup, and HTTPLIB2,
- custom install to avoid installation of unnecessary files and poor directory structure, and
- add patch for sorting out file paths, in particular this fixes localization and error during execution of `lame`.

The patch twiddling above also makes Anki seem to run fine on non-NixOS.

Note, I was thinking about using the system jquery and jquery-ui packages but didn't bother. Might be worth revisiting if there is interest.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11977
base-commit: 56aa0ff1d9d14486de2ebad3b5605c43695bae95
