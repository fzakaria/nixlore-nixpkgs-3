From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC] fetchFromGitHub for release archives
Date: Sun, 26 Jun 2016 11:02:02 +0000
Message-ID: <16513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16513
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently `fetchFromGitHub` only allows fetching the source archive.
Some programs (mainly those using autoconf) also provide a _release archive_ that includes a prebuilt configure script.

So a packager has to choose to use either 
- `fetchFromGitHub` and include `autoconf` / `autoreconfHook` plus possible some other dependencies
- `fetchurl` and specify the github url for the _release archive_.

It would be nice if we extended `fetchFromGitHub` to provide a way to download the _release archive_.

The change should be fairly trivial and backward-compatible, I'm just wondering if I'm missing something and this is already possible or if this would be considered an improvement in which case I'll be happy to make the required changes and submit a PR.

```
nixpkgs $ ag -A5 'fetch(zip|url)' | grep github.\*/release | wc -l
144
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16513
