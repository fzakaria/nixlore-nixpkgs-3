From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nginx: factor out modules into a separate file, add new "pam" module
Date: Mon, 19 Oct 2015 09:01:27 +0000
Message-ID: <10474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10474
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change removes much of the duplication created by separated handling of all `nginx` modules for stable and unstable releases. We now accept `modules` input, which should contain list of attribution sets. Those sets should have an `src` field and optionally `inputs` and `preConfigure`. All the modules have been moved into a separate `nginxModules` set. They all have been tested, and apart from the (broken) `log` module build fine.

I've also added a new `pam` module (this change was done in the first place because I didn't want to duplicate yet another module between two files).

This breaks compatibility of `nginx` derivations -- they now don't accept a bunch of flags and expect only a `modules` list instead. I believe this is a good change and we are early in the release cycle to break things.

cc @thoughtpolice @7c6f434c (maintainers)
also @offlinehacker @rickynils @wkennington (authors of recent non-Darwin-related changes)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10474
base-commit: 947fdd6b7e7f9281bad024331f242e26bdc68916
