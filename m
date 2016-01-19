From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `emacsWithPackages` loads slowly
Date: Tue, 19 Jan 2016 15:13:17 +0000
Message-ID: <12478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12478
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`emacsWithPackages` loads slower than `emacs` for users in some configurations. Initially, I thought this was due to the number of paths being set in the custom `site-start.el`. My benchmarks, however, show that this is _not_ the cause.

I now suspect the problem is that our custom `site-start.el` loads `package.el` unconditionally. I think this increases load times for users who do not have it as part of their configuration already by triggering their load hooks. I started loading it at the beginning of `site-start.el` because it must be loaded before we set `package-directory-list`, but this could be hidden behind `eval-after-load`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12478
