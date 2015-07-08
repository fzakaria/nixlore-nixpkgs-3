From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jwhois: fix path to lynx in $lynx/etc/jwhois.conf
Date: Wed, 08 Jul 2015 05:36:43 +0000
Message-ID: <8696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8696
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes issues found when jwhois attempts to launch terminal browser (lynx) for HTTP whois queries, for example:

```
$ whois blah.io
[Querying http://www.io.io/cgi-bin/whois]
[HTTP: Unable to run web browser: /usr/bin/lynx: No such file or directory]
```

Tested via:

```
grep lynx \
  /nix/store/bymgmn2vvw1n7nbb1isy87xg94s8f2ml-jwhois-4.0/etc/jwhois.conf \
  | cut -f2 -d'"' \
  | xargs stat -t
```

Should return with exit code 0.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8696
base-commit: af71fbc6f1ee86dfe40d8a92eb4fd4a21414e3e4
