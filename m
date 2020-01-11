From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssl 1.0.2 is not supported anymore
Date: Sat, 11 Jan 2020 09:33:12 +0000
Message-ID: <77503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77503
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream [ended 1.0.2 support with 2019](https://www.openssl.org/news/secadv/20191206.txt), but we still have many packages depending on it.
```bash
$ (git grep -l openssl_1_0_2 pkgs/; grep openssl_1_0_2 pkgs/top-level/all-packages.nix) | wc -l
65
```

I know of no issues since the last release, so I'm not marking it as vulnerable _yet_, but the dependents would better start migrating in advance.

Stable: it's unclear to me what we do about these in 19.09, but perhaps there won't be any notable vulnerabilities before 19.09 support ends :-)  _1.0.2 is the default in 19.03, but we don't support that anymore._

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77503
