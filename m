From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: global: GTAGSCONF path
Date: Thu, 29 Jun 2017 17:39:28 +0000
Message-ID: <26971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26971
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Discovery
`helm-gtags-update-tags` in emacs was failing for me. I dug into it and found that it runs the `global` program.

## Issue description
When I run `global`, I get an error like this,

```
$ global --single-update /Users/acowley/Documents/Projects/Foo/src/main.cpp
gtags: config file '/nix/store/w7jasgcw1vpdf2baqbz82dpr2mcswhkk-global-6.5.7/share/gtags/gtags.conf:/nix/store/w7jasgcw1vpdf2baqbz82dpr2mcswhkk-global-6.5.7/share/gtags/gtags.conf' not found.
```

However, the `gtags` executable works fine.

## Suggested Fix

If I remove the `GTAGSCONF` environment variable update [in the `global` wrapper script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/global/default.nix#L40), the problem goes away.

I did not change the `gtags` wrapper, so the issue reported in the [PR that added this setting](https://github.com/NixOS/nixpkgs/pull/24057) is still fixed as that issue only mentions the `gtags` executable.

All that said, I am not a very deep user of `global`, so I may be inadvertently breaking something. If other people think my suggested change (removing the `GTAGSCONF` setting from the `global` wrapper) is fine, I can open a PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26971
