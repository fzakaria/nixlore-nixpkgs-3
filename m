From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Changing requiredSystemFeatures changes hash
Date: Thu, 14 Mar 2019 16:32:49 +0000
Message-ID: <57649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57649
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In our setup, a hydra instance provides pre-built packages for all our necessary NixOS configuration, CI, etc...

We encountered a problem when we needed finer control over which build host gets assigned certain build steps.  Specifically rustc was repeatedly assigned to a machine that could not handle it.  (`big-parallel` had not been added to `rustc` on that nixpkgs channel).  To work around that, we changed the `requiredSystemFeatures` attribute in an overlay, to make sure the build does not fail because of resource restrictions.

Unfortunately, this changes the hash of the derivation, and thus all downstream dependencies.  This means that the official binary cache cannot serve these packages anymore, as only our local binary cache produces them, although nothing in the final artifacts is different from the original package(s).

As far as I can tell, `requiredSystemFeatures` should not have any influence on the artifact itself, only on the way it is built.  If that is the case, would it be feasible to have it not influence the resulting hash?

If not, is there any other way to influence per-package hydra behavior?

Possibly related: #16263

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57649
