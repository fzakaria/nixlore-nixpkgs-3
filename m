From: "burke" <burke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby-modules: parse build_flags correctly
Date: Mon, 16 Dec 2019 22:56:47 +0000
Message-ID: <75804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75804
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In building a gem whose native extension is a Rakefile, the previous version of this code will call essentially `rake ""`, when it means to call `rake`. This breaks the intent to call the default task.

This change converts `""` into `[]` rather than `[""]`, and probably un-breaks conditions where we're trying to pass multiple flags, since bundler/rubygems seems to want them as an array of flags.

cc @aneeshusa @zimbatm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75804
base-commit: 21770f817cf3e755ebc8427a70ec9406b83fb801
