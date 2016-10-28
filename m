From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow specifying custom "site start" in Emacs
Date: Fri, 28 Oct 2016 22:22:33 +0000
Message-ID: <19956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19956
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I opened PR #17806 to enable something like this. Basically, I want an option to do something like:
```
{pkgs ? (import <nixpkgs>)}:
with pkgs;
{
  emacs = emacsWrapper {
    pkgs = [ ];
    siteStart = ''
      ;; my elisp configuration
      ;; setup pkgs from above
    '';
  };
}
```
This would make it easier to integrate the emacs config and the emacs packages all within nixpkgs.

The PR has been reverted and I can't quite figure out how to fix it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19956
