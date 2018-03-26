From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package "codesign" on Darwin
Date: Mon, 26 Mar 2018 03:32:01 +0000
Message-ID: <37838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37838
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It looks like Apple publishes sources for its codesign utility:

https://opensource.apple.com/source/Security/Security-57031.40.6/codesign_wrapper/Makefile.auto.html

This is a good first step toward fixing #18420 and #17406. Once "codesign" is available in the environment we can start doing something like this for gdb:

```
gdb_signed = buildEnv {
  name = "gdb-signed";
  paths = [ gdb ];
  postBuild = ''
    ${darwin.codesign}/bin/codesign -s ${cert} $out/bin/gdb
  '';
}
```

Where "cert" can be provided as a config option to Nixpkgs (and eventually we can configure it on the Hydra build machines).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37838
