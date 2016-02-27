From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Several CVEs
Date: Sat, 27 Feb 2016 20:17:59 +0000
Message-ID: <13513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13513
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Please review.

nox-review is running on my build server. It isn't a small set of changes.
###### Things done:
- [X] Tested via `nix.useChroot`.
- [ ] Built on platform(s): .
- [ ] Tested compilation of all pkgs that depend on this change.
- [ ] Tested execution of binary products.
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
## Not Updated...

There are some CVEs I'm not updating for, because I'm going for low-hanging fruit to get as many as possible.
- https://lwn.net/Vulnerabilities/674843/ rails-html-sanitizer, used it gitlab
- https://lwn.net/Vulnerabilities/674609/ qemu, which they don't seem to have an updated release to patch?
- https://lwn.net/Vulnerabilities/674707/ webkitgtk4 which I'm not sure we use or not
- https://lwn.net/Vulnerabilities/672314/ ffmpeg, 3.0.0 is out, 2.8.6 is vulnerable, there may be a patch, and 1.x is way old. The ffmpeg nix expressions seem pretty complicated, and needlessly tied together into a "generic" expression. I'm going to leave this one be, too.
- https://lwn.net/Vulnerabilities/674075/ xen, but I think we're patched. Should we have a 4.6.1 though?
- https://lwn.net/Vulnerabilities/668127/ firefox / thunderbird / seamonkey, the generate_sources doesn't seem to run: `./generate_sources.rb:25:in`<main>': undefined method `match' for nil:NilClass (NoMethodError)`
- https://lwn.net/Vulnerabilities/671915/ libtiff, since the patch may not fix the issue, and upstream has not released a fix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13513
base-commit: de124cfa79476ec993239e5fb3fce567efcb61b8
