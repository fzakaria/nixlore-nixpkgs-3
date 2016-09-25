From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Allow configuration of events{} block in nginx module
Date: Sun, 25 Sep 2016 21:52:26 +0000
Message-ID: <18961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18961
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove empty `events{}` block generation from nginx module.
###### Motivation for this change

Always having an empty `events{}` block in the generated nginx configuration prevents the admin from setting a custom `events{}` configuration from `services.nginx.config`, since nginx only allows one block of this type and fails with:

```
nginx: [emerg] "events" directive is duplicate in /nix/store/p7njvyi9i1crp7dl6wrnvi33yvm6fism-nginx.conf:13
nginx.service: Main process exited, code=exited, status=1/FAILURE
```

See https://github.com/NixOS/nixpkgs/commit/3cf5d5ebed8c7c20f0da1ec3bc66388f1886b8ec#commitcomment-19065789 for more info.

I'm unaware of the reason of why this change was made in the first place. The original commit message does not contain any additional information and I have not found any problem in my testing after reverting the commit in question.
###### Things done
- [x] Tested using `nixos-rebuild test`
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18961
base-commit: 771ed59b48bc1257439b4529426cc9047aebc27b
