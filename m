From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix ruby path in gitAndTools.hub
Date: Sat, 18 Oct 2014 03:30:38 +0000
Message-ID: <4575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4575
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hub` won't work on my NixOS system with the current master branch:

```
$ hub
/run/current-system/sw/bin/hub: /nix/store/j8fazj40azabllknnppbwv7yhpsfwpf6-hub-1.12.2/bin/.hub-wrapped: /usr/bin/ruby: bad interpreter: No such file or directory
/run/current-system/sw/bin/hub: line 3: /nix/store/j8fazj40azabllknnppbwv7yhpsfwpf6-hub-1.12.2/bin/.hub-wrapped: Success
```

The problem is that `hub` searches in `lib/hub/standalone.rb` for `'/usr/bin/ruby'` and fails if that exact path can't be found.

/cc @the-kenny

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4575
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
