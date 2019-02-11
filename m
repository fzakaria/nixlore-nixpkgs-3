From: "zarybnicky" <zarybnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildStackProject: backport #53618 to 18.09
Date: Mon, 11 Feb 2019 02:26:45 +0000
Message-ID: <55548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55548
X-GitHub-Login: zarybnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm not sure what's the process for backporting changes from `master` to release branches, so I'm simply opening an issue:

In 18.09, running a `nix-build` on a `buildStackProject` expression fails without an error message due to `preConfigure` silently exiting with exit code 1 - see https://stackoverflow.com/questions/54410662. The pull request #53618 fixes that issue, despite not fixing the issue it was originally intended to fix.

Alternatively, the issue could be fixed by expanding the shorthand `[ -d ... ] && export ...` construction into a long-hand `if` and fixing 18.09, but that seems redundant as `staging` already works.

@matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55548
