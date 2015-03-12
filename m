From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grub: make sure grub builds again
Date: Thu, 12 Mar 2015 18:21:52 +0000
Message-ID: <6774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6774
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When configuring grub, it would fail to execute with the following error:

```
parallel-tests: error: required file './test-driver' not found
parallel-tests:   'automake --add-missing' can install 'test-driver'
```

So that's what I added to the preConfigure phase.

Additionally while generating documentation it needed `makeinfo`, which is part of `texinfo`.

I'm not sure whether we should disable the tests and generating documentation. Let me know if this is preferable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6774
base-commit: 42d985df996fa8ce49b292088d8b458c7285c00e
