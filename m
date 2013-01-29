From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Create NixTeX
Date: Tue, 29 Jan 2013 13:49:01 +0000
Message-ID: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TeX Live is an insane piece of bloatware: an installation of the texLiveFull attribute in Nixpkgs takes > 3.1 GB. By contrast, teTeX was "only" 261 MB. There are even quite a few packages in Nixpkgs that unwisely have a dependency on TeX Live, thereby adding 3 GB to their (build) closure.

We should be able to do better in Nixpkgs by properly componentizing TeX Live. Ideally, every CTAN package would be its own Nixpkgs package, with proper dependencies. Then other packages can have finegrained dependencies on those TeX packages that they need. And of course there should be some wrapper packages like texLiveFull to allow easy installation of all or some reasonable subset of the distribution.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287
