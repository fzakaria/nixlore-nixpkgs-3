From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oraclejdk8jce oraclejre8jce: add JCE versions JDK8 & JRE8
Date: Thu, 20 Aug 2015 06:01:16 +0000
Message-ID: <9361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9361
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently not JCE installed version of Oracle JDK8 or JRE8 are provided. This change addresses that by added new packages named:
- `oraclejdk8jce`: this is the JCE installed version of oraclejdk8
- `oraclejre8jce`: this is the JCE installed version of oraclejre8

This also fixes the `installjce` logic where in JDK/JRE8 the name of the unlimited JCE policy directory added a suffix of JDK8 by adding wildcard.

I tested this off of commit `1357692` with this patch applied checking the JARs in `jre/lib/security` subdir are different in the non-JCE version with the JCE installed version like so:

``` bash
nix-env -f . -iA oraclejdk8
declare jhome=$(dirname $(readlink -f $(which java)))/..
shasum ${jhome}/jre/lib/security/*.jar

# check that these SHA sums are different to following:

nix-env -f . -iA oraclejdk8jce
declare jhome=$(dirname $(readlink -f $(which java)))/..
shasum ${jhome}/jre/lib/security/*.jar
```

Cheers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9361
base-commit: 457878482000f59133487772e66971e2e797c8a6
