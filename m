From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bazel does not read /etc/bazelrc
Date: Thu, 10 Oct 2019 13:25:57 +0000
Message-ID: <70911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70911
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

By default and according to bazel documentation (https://docs.bazel.build/versions/master/guide.html#where-are-the-bazelrc-files), bazel is looking for a system-wide configuration is `/etc/bazel.bazelrc`.

In ba327a54b67732a715cc4237f5de20411b635319 I decided to override this path and make it point in `$out/etc/bazelrc`. It was the easiest solution to pass arguments to bazel in order to fix a few runtime issues.

However it breaks the assumption that user can configure bazel using `/etc/bazel.bazelrc`.

**To Reproduce**

- Use bazel from nixpkgs with `nix run nixpkgs.bazel`.
- Set some bazel settings in your `/etc/bazel.bazelrc` file
- Observe that bazel ignores this file

**Expected behavior**

I'm opening this bug report to discuss what should be the expected behavior here? Should we respect the `/etc/bazel.bazelrc`? If yes, I'll open a pull request to restore the previous behavior.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70911
