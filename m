From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update Perl LWP and dependencies
Date: Wed, 01 Jul 2015 19:43:29 +0000
Message-ID: <8592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8592
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates LWP from 6.05 to 6.13. Also update the following dependencies:
- EncodeLocale 1.03 → 1.05
- IOHTML 0.04 → 1.001
- NetHTTP 6.06 → 6.09
- URI 1.60 → 1.68

Also add myself as maintainer to these packages since there does not appear to be a prior maintainer.

Note, recent LWPs attempt to do a connection to the local hostname but can be convinced to use "localhost" instead using the added patch.

Also note that since, for example, `cacert` and `wget` have dependencies on LWP this will cause quite a number of rebuilds. A bit above 3000 packages would be rebuilt according to nox-review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8592
base-commit: 369febb9569bdd3ddb76d8de2db6e27441d13e9f
