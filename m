From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] journald service docs: Add helpful comments about the journal getting full
Date: Wed, 22 Apr 2020 00:18:46 +0000
Message-ID: <85735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85735
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Follow-up to #85692: Explain that, and how, the journal can get full very quickly when applications spam.

Computation:
```
10000 {message burst limit} * 2 {30s slots per minute} * 60 {minutes per hour} * 100 {Bytes per log line} / 1e9 {B/GB}
= 0.12 {GB/hour}

At 4 GB limit that's 33 hours of logging == 1 day and a bit.
```
###### Things done

- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85735
base-commit: ffc0e67742b5ecb9116b1fb4689445d5dccf7f40
