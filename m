From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cinnamon.gh_update: init at 0.0.1
Date: Tue, 28 Jan 2020 20:53:11 +0000
Message-ID: <78729.patch.ccd339439fe7@nixpkgs.nixlore.dev>
In-Reply-To: <78729@nixpkgs.nixlore.dev>
References: <78729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78729/commits/ccd339439fe78fc254e460332dfdb051c4d5a87e
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/gh_update/default.nix  |  13 ++
 pkgs/desktops/cinnamon/gh_update/gh_update.js | 125 ++++++++++++++++++
 .../cinnamon/gh_update/package-lock.json      |  18 +++
 pkgs/desktops/cinnamon/gh_update/package.json |  23 ++++
 4 files changed, 179 insertions(+)
 create mode 100644 pkgs/desktops/cinnamon/gh_update/default.nix
 create mode 100755 pkgs/desktops/cinnamon/gh_update/gh_update.js
 create mode 100644 pkgs/desktops/cinnamon/gh_update/package-lock.json
 create mode 100644 pkgs/desktops/cinnamon/gh_update/package.json

diff --git a/pkgs/desktops/cinnamon/gh_update/default.nix b/pkgs/desktops/cinnamon/gh_update/default.nix
new file mode 100644
index 000000000000..d7d348e20779
--- /dev/null
+++ b/pkgs/desktops/cinnamon/gh_update/default.nix
@@ -0,0 +1,13 @@
+{}:
+
+let
+  pkgs = import ../../../../. { };
+  nixNodePackage = builtins.fetchGit {
+    url = "git@github.com:mkg20001/nix-node-package";
+    rev = "2b7a5d1dff02ca7f95e651c60476f17c720a3e72";
+  };
+  makeNode = import "${nixNodePackage}/nix/default.nix" pkgs {
+    root = ./.;
+    nodejs = pkgs.nodejs-10_x;
+  };
+in makeNode { }
diff --git a/pkgs/desktops/cinnamon/gh_update/gh_update.js b/pkgs/desktops/cinnamon/gh_update/gh_update.js
new file mode 100755
index 000000000000..0c8f535ce3e3
--- /dev/null
+++ b/pkgs/desktops/cinnamon/gh_update/gh_update.js
@@ -0,0 +1,125 @@
+#!/usr/bin/env node
+
+'use strict'
+
+// Get the latest tag matching the semver policy for the specified github slug
+
+const fetch = require('node-fetch')
+const Semver = require('semver')
+
+const log = console.error // eslint-disable-line no-console
+
+const wait = (i) => new Promise((resolve, reject) => setTimeout(resolve, i))
+
+async function fetchReleases (slug, page, id) {
+  const params = {}
+
+  if (page) {
+    params.page = page
+  }
+
+  const url = `https://api.github.com/repos/${slug}/releases${id ? `/${id}` : '?' + String(new URLSearchParams(params))}`
+
+  log('GET %s', url)
+  const res = await fetch(url)
+
+  if (res.status === 403) { // we're out of requests, wait
+    log('Out of requests, waiting 5 mins...')
+    await wait(5 * 60 * 1000)
+    return fetchReleases(slug, page, id)
+  }
+
+  if (res.status - (res.status % 100) !== 200) {
+    throw new Error(`Failed to fetch data: ${res.status}`)
+  }
+
+  return {
+    res: await res.json(),
+    next: res.headers.get('link') && res.headers.get('link').indexOf('next') !== -1
+  }
+}
+
+async function fetchTags (slug, page, id) {
+  const params = {}
+
+  if (page) {
+    params.page = page
+  }
+
+  const url = `https://api.github.com/repos/${slug}/tags${id ? `/${id}` : '?' + String(new URLSearchParams(params))}`
+
+  log('GET %s', url)
+  const res = await fetch(url)
+
+  if (res.status === 403) { // we're out of requests, wait
+    log('Out of requests, waiting 5 mins...')
+    await wait(5 * 60 * 1000)
+    return fetchReleases(slug, page, id)
+  }
+
+  if (res.status - (res.status % 100) !== 200) {
+    throw new Error(`Failed to fetch data: ${res.status}`)
+  }
+
+  return {
+    res: await res.json(),
+    next: res.headers.get('link') && res.headers.get('link').indexOf('next') !== -1
+  }
+}
+
+function releasesProcessVersions (semver, versionList) {
+  return versionList.res.filter(v => {
+    if (v.prerelease || v.draft) return false
+    if (!semver) return true
+    return Semver.satisfies(v.tag_name.replace(/^v/, ''), semver)
+  })
+}
+
+function tagsProcessVersions (semver, versionList) {
+  return versionList.res.filter(v => {
+    if (!semver) return true
+    return Semver.satisfies(v.name.replace(/^v/, ''), semver)
+  })
+}
+
+async function fetchLatestMatching (slug, semver) {
+  let page = 1
+
+  let versionFound
+
+  while (!versionFound) {
+    const res = await fetchReleases(slug, page)
+
+    const versions = await releasesProcessVersions(semver, res)
+
+    if (versions.length) {
+      versionFound = versions[0]
+    }
+
+    if (!res.next) { break }
+
+    page++
+  }
+
+  page = 1
+
+  while (!versionFound) {
+    const res = await fetchTags(slug, page)
+
+    const versions = await tagsProcessVersions(semver, res)
+
+    if (versions.length) {
+      versionFound = versions[0]
+    }
+
+    if (!res.next) { break }
+  }
+
+  if (!versionFound) {
+    throw new Error('Semver policy isn\'t matching anything at all - Is it even correct?')
+  }
+
+  console.log(versionFound.tag_name || versionFound.name) // eslint-disable-line no-console
+}
+
+fetchLatestMatching(...process.argv.slice(2))
diff --git a/pkgs/desktops/cinnamon/gh_update/package-lock.json b/pkgs/desktops/cinnamon/gh_update/package-lock.json
new file mode 100644
index 000000000000..812b1ce35bdc
--- /dev/null
+++ b/pkgs/desktops/cinnamon/gh_update/package-lock.json
@@ -0,0 +1,18 @@
+{
+  "name": "gh_update",
+  "version": "0.0.1",
+  "lockfileVersion": 1,
+  "requires": true,
+  "dependencies": {
+    "node-fetch": {
+      "version": "2.6.0",
+      "resolved": "https://registry.npmjs.org/node-fetch/-/node-fetch-2.6.0.tgz",
+      "integrity": "sha512-8dG4H5ujfvFiqDmVu9fQ5bOHUC15JMjMY/Zumv26oOvvVJjM67KF8koCWIabKQ1GJIa9r2mMZscBq/TbdOcmNA=="
+    },
+    "semver": {
+      "version": "7.1.1",
+      "resolved": "https://registry.npmjs.org/semver/-/semver-7.1.1.tgz",
+      "integrity": "sha512-WfuG+fl6eh3eZ2qAf6goB7nhiCd7NPXhmyFxigB/TOkQyeLP8w8GsVehvtGNtnNmyboz4TgeK40B1Kbql/8c5A=="
+    }
+  }
+}
diff --git a/pkgs/desktops/cinnamon/gh_update/package.json b/pkgs/desktops/cinnamon/gh_update/package.json
new file mode 100644
index 000000000000..3663388c3b5b
--- /dev/null
+++ b/pkgs/desktops/cinnamon/gh_update/package.json
@@ -0,0 +1,23 @@
+{
+  "dependencies": {
+    "node-fetch": "^2.6.0",
+    "semver": "^7.1.1"
+  },
+  "bin": {
+    "gh_update": "./gh_update.js"
+  },
+  "name": "gh_update",
+  "version": "0.0.1",
+  "description": "Script to get latest version from github by semver matching",
+  "main": "gh_update.js",
+  "scripts": {
+    "test": "echo \"Error: no test specified\" && exit 1"
+  },
+  "keywords": [
+    "github",
+    "nixpkgs",
+    "update"
+  ],
+  "author": "Maciej Krüger <mkg20001@gmail.com>",
+  "license": "MPL-2.0"
+}
