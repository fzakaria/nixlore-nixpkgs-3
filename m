From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive: use texlive.info snapshot
Date: Wed, 27 Nov 2019 04:33:42 +0000
Message-ID: <74305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74305
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Recently I've been told that there are some daily snapshots of tlnet/archive available [1].  @norbusan kindly agreed to allow us to use that mirror of his [2][3]. This PR is switching `texlive` to use it as a primary download.

Thanks to @dtzWill for pointing out the mailinglist thread.

[1] https://tug.org/pipermail/tex-live/2019-November/044445.html
[2] https://tug.org/pipermail/tex-live/2019-November/044452.html
[3] https://tug.org/pipermail/tex-live/2019-November/044456.html

###### Things done

- [x] Compared checksums for tarballs against tarballs from my mirror using sha256sum
- [x] Rebuilt texlive.combined.scheme-full with `--option subsituters ""`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74305
base-commit: 4692b6e320abdd30b550a0e5a6a57ebc17b9a58f
