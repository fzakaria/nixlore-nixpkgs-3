From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel: shrink output size / closure
Date: Thu, 19 Jul 2018 14:20:02 +0000
Message-ID: <43813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43813
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ du -hs /nix/store/8r49ijzjpc096ixzwk62vykr1h9rranq-bazel-0.15.1
102M	/nix/store/8r49ijzjpc096ixzwk62vykr1h9rranq-bazel-0.15.1
$ du -sch $(nix-store -qR /nix/store/8r49ijzjpc096ixzwk62vykr1h9rranq-bazel-0.15.1)
…
576M	total
```

We should trim that down, there is a design document on how to do that:
https://docs.google.com/document/d/1Igmv-2GfXkoVFWTXvBYPeniQom8nLAwzqzridDlBIS4/edit#

cc maintainer @mboes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43813
