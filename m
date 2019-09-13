From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] radicale: Fix runtime
Date: Fri, 13 Sep 2019 23:00:11 +0000
Message-ID: <68713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68713
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed pkg_resources module, which apparently comes from setuptools
according to https://stackoverflow.com/a/10538412/6605742

###### Motivation for this change
Fixes radicale and therefore the NixOS test as well for #68361 

###### Things done

- [x] Ran the NixOS test successfully
- [x] Run the radicale binary, which now doesn't throw a `pkg_resourceS` error anymore

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68713
base-commit: 0c457cb348c66abfc26abbbccc2b42d78f52d458
