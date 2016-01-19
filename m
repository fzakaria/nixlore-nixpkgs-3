From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The generic Haskell builder should call test suites directly instead of relying on "cabal test"
Date: Tue, 19 Jan 2016 10:02:15 +0000
Message-ID: <12468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12468
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@snoyberg suggests in https://github.com/hspec/hspec/issues/232#issuecomment-172793787 that Stackage gets more reliable results from test suites when calling them _directly_ instead of relying on `./Setup test`, which has a tendency to lose screen output. So I suppose we should try that, see whether the change breaks any currently succeeding builds, and go for it if it doesn't.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12468
