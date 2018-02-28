From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeFontsConf and extra include directories
Date: Wed, 28 Feb 2018 12:33:47 +0000
Message-ID: <36116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36116
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`makeFontsConf` allows to add font search paths, but not include paths. Do we want to allow adding include paths (I would like to), and when could we do this?

Context: LibreOffice build wants to have fonts for the unit tests, and it would really like Calibri to map to the metrically compatible Carlito. Carlito ships with a `conf.d` directory that includes a corresponding config, but `makeFontsConf` doesn't support adding such includes (outside NixOS where the global include directory can be composed). This is easy to work around with `sed`, but using `sed` on the output of XSLT seems to be a bit wrong as a long-term solution.

Unfortunately, adding it to `make-fonts-conf.xsl` causes a `fontconfig` rebuild, which is a full GUI rebuild. Should we just do this on `staging`? Just do this on `staging` after 18.03? After the current `staging` gets merged?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36116
