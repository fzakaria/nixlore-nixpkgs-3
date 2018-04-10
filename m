From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03 Zero Hydra Failures (generic + x86_64-linux)
Date: Tue, 10 Apr 2018 20:40:29 +0000
Message-ID: <36453.c380239376@nixpkgs.nixlore.dev>
In-Reply-To: <36453@nixpkgs.nixlore.dev>
References: <36453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36453#issuecomment-380239376
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While preparing #38702, I found some packages that don't currently build on hydra but seem to require further investigation. Here's a (dynamic) list for reference: 

###### Done 

- [x] `commandergenius`
- [x] `coreclr`: ok after version bump
- [x] `darwin-opencflite`: fixed in #38329 , ~~not yet merged~~
- [x] `extundelete`: fixed in #38954 
- [x] `haskellPackages.fsnotify-conduit`: master has `hydraPlatforms=platforms.none`
- [x] `haskellPackages.powerqueue-distributed`: master has `hydraPlatforms=platforms.none`
- [x] `haskellPackages.rocksdb-haskell`: master has `hydraPlatforms=platforms.none` 
- [x] `hpx`
- [x] `kdeApplications.mbox-importer`: builds locally but fails on hydra  (log limit exceeded). (39018) 
- [x] `mailutils`: 1 test case fails sporadically on hydra, not reproducible. Perhaps fixed in #38708 .
- [x] `opendylan` 
- [x] `openshift` 
- [x] `python36Packages.bayespy`: ok after numpy bump
- [x] `python27Packages.graph-tool` 
- [x] `pythonPackages.pygame_sdl2`
- [x] `python36Packages.pyechnoest`
- [x] `salt`: ~~unmerged~~ fix+bump in #35891

###### Failure not reproducible

- [x] `buildbot` ok now, looks like the failing hydra job was restarted
- [x] `consul-alerts` ok now, looks like the failing hydra job was restarted
- [x] `gitAndTools.git-annex-remote-b2` ok now, looks like the failing hydra job was restarted
- [x] `python27Packages.pyparted`  ok now
- [x] `ispc`

###### Open 

- [ ] `haskellPackages.hw-prim-bits`: seems to compile but tests fails
- [ ] `libminc`: compiles but one test case fails
- [ ] `libretro.mame`: fails on 18.03 but same version succeeds on master
- [ ] `python27Packages.google_api_core`: builds on master after a version bump as part of a large batch of updates, not sure what needs to be picked for 18.03
- [ ] `python27Packages.moinmoin`: tests fail, same version builds on master
- [ ] `pythonPackages.pytorch`: ~~looks like it might build with gcc6~~
