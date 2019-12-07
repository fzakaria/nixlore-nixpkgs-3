From: "ldeck" <ldeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: idea-ultimate-2019.2.4 dependencies couldn't be built
Date: Sat, 07 Dec 2019 20:53:10 +0000
Message-ID: <75171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75171
X-GitHub-Login: ldeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
idea-ultimate’s dependency `jbrsdk-11_0_2-osx-x64-b485.1.tar.gz` fails to resolve.

That file does not appear to have existed at JetBrains. Was the file intended `jbrsdk-11_0_4-osx-x64-b485.1.tar.gz`? See https://bintray.com/jetbrains/intellij-jbr/jbrsdk11-osx-x64/485.1#files

**To Reproduce**
`nix-env -i idea-ultimate`

**Expected behavior**
Successful install.

**Additional context**
Actual results:
```
nix-env -i idea-ultimate
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
installing 'idea-ultimate-2019.2.4'
these derivations will be built:
  /nix/store/i4xb78g09ssv5l7vbn44gw3ic18a2h9s-ideaIU-2019.2.4-no-jbr.tar.gz.drv
  /nix/store/mwr78abqhzi2flz0pk5lms983055ayc3-download_file?file_path=jbrsdk-11_0_2-osx-x64-b485.1.tar.gz.drv
  /nix/store/kmiwqkjw9nlvjbqdd50nr72wm4mp354w-jetbrainsjdk-485.1.drv
  /nix/store/wjf42ab4pxhbnzs74s3lbrv8zjh23y5m-idea-ultimate-2019.2.4.drv
building '/nix/store/i4xb78g09ssv5l7vbn44gw3ic18a2h9s-ideaIU-2019.2.4-no-jbr.tar.gz.drv'...

trying https://download.jetbrains.com/idea/ideaIU-2019.2.4-no-jbr.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   154  100   154    0     0    130      0  0:00:01  0:00:01 --:--:--   130
100  670M  100  670M    0     0  2500k      0  0:04:34  0:04:34 --:--:-- 2555k
building '/nix/store/mwr78abqhzi2flz0pk5lms983055ayc3-download_file?file_path=jbrsdk-11_0_2-osx-x64-b485.1.tar.gz.drv'...

trying https://bintray.com/jetbrains/intellij-jdk/download_file?file_path=jbrsdk-11_0_2-osx-x64-b485.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download download_file?file_path=jbrsdk-11_0_2-osx-x64-b485.1.tar.gz from any mirror
builder for '/nix/store/mwr78abqhzi2flz0pk5lms983055ayc3-download_file?file_path=jbrsdk-11_0_2-osx-x64-b485.1.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/kmiwqkjw9nlvjbqdd50nr72wm4mp354w-jetbrainsjdk-485.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wjf42ab4pxhbnzs74s3lbrv8zjh23y5m-idea-ultimate-2019.2.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wjf42ab4pxhbnzs74s3lbrv8zjh23y5m-idea-ultimate-2019.2.4.drv' failed
```

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixpkgs' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixpkgs' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.0.0, macOS 10.15.1`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(ldeck): `"nixpkgs-20.03pre204216.cc6cf0a96a6"`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixpkgs' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - nixpkgs: `/Users/ldeck/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75171
