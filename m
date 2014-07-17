From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mass-replace_`license_=3D_"foo"`_with_licenses.=E2=80=A6?=
Date: Thu, 17 Jul 2014 11:40:42 +0000
Message-ID: <2999.c49296071@nixpkgs.nixlore.dev>
In-Reply-To: <2999@nixpkgs.nixlore.dev>
References: <2999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2999#issuecomment-49296071
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that there is a standard for short identifiers (http://spdx.org/licenses/), I got an idea.

I think the point of using lib.licenses.\* attributes (over free form text) were 1) to prevent typos and 2) to attach metadata to licenses. With a standard identifier set, there is no need for attaching metadata _in nixpkgs_, that metadata can be managed externally. The remaining issue is preventing license typos. This can be done by adding `validLicenses = [ <all_spdx.org_short_identifiers> ]` to lib/licenses.nix and checking that meta.license appears in validLicenses.

Thoughts?
