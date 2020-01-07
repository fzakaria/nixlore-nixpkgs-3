From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of sha1 for fixed-output derivations in nixpkgs
Date: Tue, 07 Jan 2020 15:45:08 +0000
Message-ID: <77238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77238
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
We're in 2020 and:
 - chosen-prefix sha1 collisions can now be found for [as little as $45,000](https://arstechnica.com/information-technology/2020/01/pgp-keys-software-security-and-much-more-threatened-by-new-sha1-exploit/)
 - a classic collision can be found [for as little as $11k](https://sha-mbles.github.io/)

Biggest usage of sha1 is files generated for Node packages:

```
2372	pkgs/development/node-packages/node-packages-v10.nix
1741	pkgs/servers/web-apps/codimd/yarn.nix
1644	pkgs/applications/version-management/gitlab/yarnPkgs.nix
1485	pkgs/servers/monitoring/prometheus/webui-yarndeps.nix
1481	pkgs/servers/gotify/yarndeps.nix
476	pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.nix
421	pkgs/applications/networking/cluster/spacegun/node-packages.nix
290	pkgs/servers/rippled/package.nix
213	pkgs/development/compilers/elm/packages/node-packages.nix
189	pkgs/development/web/remarkjs/node-packages.nix
169	pkgs/development/mobile/androidenv/generated/packages.nix
141	pkgs/development/node-packages/node-packages-v12.nix
127	pkgs/applications/networking/instant-messengers/riot/riot-desktop-yarndeps.nix
116	pkgs/servers/matrix-synapse/matrix-appservice-slack/node-packages.nix
88	pkgs/misc/base16-builder/node-packages-generated.nix
74	pkgs/development/mobile/androidenv/generated/addons.nix
73	pkgs/development/node-packages/node-packages-v13.nix
70	pkgs/development/compilers/graalvm/default.nix
66	pkgs/applications/networking/instant-messengers/matrix-recorder/node-packages.nix
48	pkgs/tools/networking/airfield/node-packages.nix
48	pkgs/development/misc/google-clasp/node-packages.nix
36	pkgs/development/mobile/androidenv/generated/system-images-android.nix
33	pkgs/servers/web-apps/cryptpad/node-packages-generated.nix
33	pkgs/development/mobile/androidenv/generated/system-images-google_apis.nix
10	pkgs/development/mobile/androidenv/generated/system-images-android-tv.nix
6	pkgs/tools/package-management/nixui/node-packages.nix
6	pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix
6	pkgs/development/mobile/androidenv/generated/system-images-android-wear.nix
6	pkgs/development/mobile/androidenv/convertaddons.xsl
4	pkgs/development/mobile/androidenv/generated/system-images-android-wear-cn.nix
2	pkgs/development/mobile/androidenv/convertpackages.xsl
2	pkgs/applications/networking/browsers/mozilla-plugins/google-talk-plugin/default.nix
1	pkgs/tools/typesetting/tex/texlive/default.nix
1	pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
1	pkgs/development/tools/unity3d/default.nix
1	pkgs/development/mobile/androidenv/convertsystemimages.xsl
1	pkgs/development/libraries/wxsqliteplus/default.nix
1	pkgs/development/libraries/wxsqlite3/default.nix
1	pkgs/development/haskell-modules/configuration-hackage2nix.yaml
1	pkgs/development/haskell-modules/configuration-common.nix
1	pkgs/build-support/vm/rpm/rpm-closure.pl
1	pkgs/applications/office/grisbi/default.nix
1	pkgs/applications/graphics/gcolor2/default.nix
1	doc/release-notes.xml
```

### Steps to resolve, higher level

 - [ ] generator tools should be updated to use better hashes:
   - [ ] node2nix
   - [ ] yarn2nix
 - [ ] generator tools should be updated to print out how they were generated:
   - [ ] yarn2nix-moretea.yarn2nix
 - [ ] update all the packages which use generated dependency files
 - [x] update all the packages which use sha1 without a generator

### Files to address

- [x] `pkgs/applications/graphics/gcolor2/default.nix`
- [x] `pkgs/applications/networking/browsers/mozilla-plugins/google-talk-plugin/default.nix`
- [x] ~~`pkgs/applications/networking/cluster/spacegun/node-packages.nix`~~ #232957
- [x] ~~`pkgs/applications/networking/instant-messengers/matrix-recorder/node-packages.nix`~~
- [x] `pkgs/applications/networking/instant-messengers/riot/riot-desktop-yarndeps.nix` 0f59dba39f98933e67bd4e7c28a422ab027b2176
- [x] `pkgs/applications/office/grisbi/default.nix`
- [x] `pkgs/applications/version-management/gitlab/yarnPkgs.nix` 2d1057f19eafc7632afbe00ec5b42797e62fc311
- [x] `pkgs/build-support/vm/rpm/rpm-closure.pl`
- [x] `pkgs/development/compilers/elm/packages/`
- [x] `pkgs/development/compilers/graalvm/default.nix`
- [x] `pkgs/development/haskell-modules/configuration-common.nix` (false positive)
- [x] `pkgs/development/haskell-modules/configuration-hackage2nix.yaml` (false positive)
- [x] `pkgs/development/libraries/wxsqlite3/default.nix`
- [x] `pkgs/development/libraries/wxsqliteplus/default.nix`
- [x] `pkgs/development/tools/google-clasp/default.nix`
- [ ] `pkgs/development/mobile/androidenv/repo.json`
- [ ] `pkgs/development/mobile/androidenv/compose-android-packages.nix`
- [x] `pkgs/development/node-packages/node-env.nix`
- [x] `pkgs/development/node-packages/node-packages.nix`
- [x] `pkgs/development/tools/unity3d/default.nix`
- [ ] `pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.lock`
- [ ] `pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.nix`
- [ ] `pkgs/development/web/netlify-cli/node-packages.nix`
- [x] ~~`pkgs/development/web/remarkjs/node-packages.nix`~~
- [ ] `pkgs/games/minecraft-servers/versions.json`
- [x] `pkgs/misc/base16-builder/node-packages-generated.nix`
- [x] `pkgs/servers/gotify/yarndeps.nix` #253565
- [x] `pkgs/servers/matrix-synapse/matrix-appservice-slack/`
- [x] `pkgs/servers/monitoring/prometheus/webui-yarndeps.nix` c319107a930fc1bbec20751faafab6409ef61c6b
- [x] `pkgs/servers/rippled/package.nix`
- [x] `pkgs/servers/web-apps/codimd/yarn.nix` 149fb9c5297743eab8ada70aed66b2a5546efc32
- [x] ~~`pkgs/servers/web-apps/cryptpad/node-packages-generated.nix`~~ 1c0cc017b5e8788451e919cbf81b29b60916dda1
- [x] ~~`pkgs/tools/networking/airfield/node-packages.nix`~~ #232907
- [x] ~~`pkgs/tools/package-management/nixui/node-packages.nix`~~ https://github.com/NixOS/nixpkgs/pull/174200
- [x] `pkgs/tools/typesetting/tex/texlive/default.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77238
