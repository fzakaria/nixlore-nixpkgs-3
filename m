From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Opening a shell with a python library should display a big warning
Date: Mon, 29 Oct 2018 13:25:46 +0000
Message-ID: <49396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49396
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# See https://github.com/NixOS/nixpkgs/issues/49396#issuecomment-434690873 for the current status of this issue

Remainder of this top post is here for historical reasons

------

Reproducer: `nix-shell '<nixpkgs>' -A notmuch --run "python3"` (with `python3` in the path). Notice that there is a traceback mixing up python 2 and python 3 libraries.

`notmuch` requires `python2` libraries (in the current nixpkgs setup). But its test framework requires `python3`, hence the issue.

I think we can do better than crash horribly when running python 3 with python 2 libraries in the path. Idea: don't set directly `PYTHONPATH`, but set `NIX_PYTHON2PATH` and `NIX_PYTHON3PATH`, and use a wrapper around `python2` and `python3` to add `NIX_PYTHON2PATH` and `NIX_PYTHON3PATH` at the end of `PYTHONPATH` (so that users can override the path if they want).

What do you think about this?

cc @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49396
