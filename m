From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] asciidoc: add missing dependency on sourceHighlight/highlight/pygments
Date: Mon, 23 Sep 2013 19:58:31 +0000
Message-ID: <1003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1003
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this asciidoc will fail when it tries to highlight source code
listings. It increases the closure size from 255 MiB to 438 MiB though
(mostly because of boost).

Discussion:
I'm unsure of what is the best way to handle this dependency. I see a few options:
1. Leave as is (i.e. don't merge this). Currently you get an error message if trying to highlight source code listings, and you have to install one or more of the above dependencies yourself.
2. Add this behind an "enableSourceFilter" parameter. If true, install dependencies, else behave as today.
3. Accept that the source highlight filter is a part of asciidoc (it comes with the source archive), and add the dependencies unconditionally (like this pull does)

Comments?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1003
base-commit: 381fd4fb616e7742535736c1b3b2a5831b12ec04
