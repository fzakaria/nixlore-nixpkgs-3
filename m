From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macOS Catalina source builds fail (for example, iterm2)
Date: Thu, 20 Feb 2020 15:37:56 +0000
Message-ID: <80647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80647
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I've tried building two packages from source on my new MacBook Air running macOS 10.15/Catalina (`iterm2` and a custom expression for `signal`), and both times I get the same set of errors involving Xcode/iOS simulator/permissions/etc. It never seems to start to the build. Example:
```
% nix-env -i iterm2

installing 'iterm2-3.3.9'
these derivations will be built:
  /nix/store/q0nxm8k94ph0360c5yzmilhkk244i4gc-iterm2-3.3.9.drv
these paths will be fetched (6.53 MiB download, 30.37 MiB unpacked):
  /nix/store/03jbq7187qx37zqd2aa2fm4lxdjx5lmn-ed-1.15
  /nix/store/1qw720nn8vs07kl3bhbx7f5arc1156nc-source
  /nix/store/4wgaaplq0xpyf4kmd004ab1rjj2gilhb-patch-2.7.6
  /nix/store/c6m2442wbvcflsx33ybwf72c6sgr0460-diffutils-3.7
  /nix/store/fhwyw7wmhi9b6z7fvyvnbwz8kwb31f4l-adv_cmds-osx-10.5.8-locale
  /nix/store/k9gdm7sinkivy4l76261l9zm06qwx4d5-stdenv-darwin
  /nix/store/l3pxayz2xc1ldvph48xw5if3mgv56242-gnumake-4.2.1
  /nix/store/s2gzkzg22m8jg0nbgza4jz0vbs77sgzp-gawk-5.0.1
copying path '/nix/store/1qw720nn8vs07kl3bhbx7f5arc1156nc-source' from 'https://cache.nixos.org'...
copying path '/nix/store/fhwyw7wmhi9b6z7fvyvnbwz8kwb31f4l-adv_cmds-osx-10.5.8-locale' from 'https://cache.nixos.org'...
copying path '/nix/store/c6m2442wbvcflsx33ybwf72c6sgr0460-diffutils-3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/03jbq7187qx37zqd2aa2fm4lxdjx5lmn-ed-1.15' from 'https://cache.nixos.org'...
copying path '/nix/store/s2gzkzg22m8jg0nbgza4jz0vbs77sgzp-gawk-5.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/l3pxayz2xc1ldvph48xw5if3mgv56242-gnumake-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4wgaaplq0xpyf4kmd004ab1rjj2gilhb-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/k9gdm7sinkivy4l76261l9zm06qwx4d5-stdenv-darwin' from 'https://cache.nixos.org'...
building '/nix/store/q0nxm8k94ph0360c5yzmilhkk244i4gc-iterm2-3.3.9.drv'...
unpacking sources
unpacking source archive /nix/store/1qw720nn8vs07kl3bhbx7f5arc1156nc-source
source root is source
patching sources
applying patch /nix/store/fwdhwxd3qs62k9w8gddl45q6wk88fiyk-disable_updates.patch
patching file sources/iTermPreferences.m
Hunk #1 succeeded at 195 (offset 6 lines).
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/yal9lwykvrf5mk1n608zx18yf69q776c-bash-4.4-p23/bin/bash Deployment
xcodebuild -parallelizeTargets -target iTerm2 -configuration Deployment && \
chmod -R go+rX build/Deployment
2020-02-20 07:45:19.624 xcodebuild[25641:1753706] Error Domain=com.apple.CoreSimulator.SimError Code=160 "Unable to determine SimDeviceSet, set_path=(null)" UserInfo={NSLocalizedDescription=Unable to determine SimDeviceSet, set_path=(null), NSUnderlyingError=0x7fdbf8a62170 {Error Domain=NSPOSIXErrorDomain Code=12 "Cannot allocate memory" UserInfo={NSLocalizedFailureReason=Allocation or initialization failed., NSLocalizedDescription=Failed to initialize simulator device set.}}}
2020-02-20 07:45:19.629 xcodebuild[25641:1753706]  iOSSimulator: [SimServiceContext defaultDeviceSetWithError:] returned nil (Error Domain=com.apple.CoreSimulator.SimError Code=160 "Failed to initialize simulator device set." UserInfo={NSLocalizedFailureReason=Failed to subscribe to notifications from CoreSimulatorService., NSLocalizedDescription=Failed to initialize simulator device set., NSUnderlyingError=0x7fdbf8ac0b90 {Error Domain=com.apple.CoreSimulator.SimError Code=160 "Unable to determine SimDeviceSet, set_path=(null)" UserInfo={NSLocalizedDescription=Unable to determine SimDeviceSet, set_path=(null), NSUnderlyingError=0x7fdbf8a62170 {Error Domain=NSPOSIXErrorDomain Code=12 "Cannot allocate memory" UserInfo={NSLocalizedFailureReason=Allocation or initialization failed., NSLocalizedDescription=Failed to initialize simulator device set.}}}}}). Simulator device support disabled.
2020-02-20 07:45:20.369 xcodebuild[25641:1753525] [MT] IDELogStore: Failed to open log store at /var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Logs/Build
2020-02-20 07:45:20.370 xcodebuild[25641:1753525] [MT] IDELogStore: Failed to open Build log store: Error Domain=IDEFoundationErrorDomain Code=1 "Unable to create log store directory at '/var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Logs/Build': (513) You don’t have permission to save the file “Build” in the folder “Logs”." UserInfo={NSLocalizedDescription=Unable to create log store directory at '/var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Logs/Build': (513) You don’t have permission to save the file “Build” in the folder “Logs”.}. User info: {
    NSLocalizedDescription = "Unable to create log store directory at '/var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Logs/Build': (513) You don\U2019t have permission to save the file \U201cBuild\U201d in the folder \U201cLogs\U201d.";
}.
2020-02-20 07:45:20.653 xcodebuild[25641:1753525] [MT] IDELogStore: Failed to open log store at /var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Logs/Package
2020-02-20 07:45:20.654 xcodebuild[25641:1753525] [MT] IDELogStore: Failed to open Package log store: Error Domain=IDEFoundationErrorDomain Code=1 "Unable to create log store directory at '/var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Logs/Package': (513) You don’t have permission to save the file “Package” in the folder “Logs”." UserInfo={NSLocalizedDescription=Unable to create log store directory at '/var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Logs/Package': (513) You don’t have permission to save the file “Package” in the folder “Logs”.}. User info: {
    NSLocalizedDescription = "Unable to create log store directory at '/var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Logs/Package': (513) You don\U2019t have permission to save the file \U201cPackage\U201d in the folder \U201cLogs\U201d.";
}.
2020-02-20 07:45:20.687 xcodebuild[25641:1753525] Couldn't create intermediates directory: You don’t have permission to save the file “Intermediates.noindex” in the folder “Build”.
Couldn't set atribute on intermediates directory: setxattr(/var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Build/Intermediates.noindex, com.apple.xcode.CreatedByBuildSystem, true): No such file or directory (2)
Couldn't set atribute on intermediates directory: setxattr(/var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Build/Intermediates.noindex, com.apple.xcode.CreatedByBuildSystem, true): No such file or directory (2)
Couldn't set atribute on intermediates directory: setxattr(/var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Build/Intermediates.noindex, com.apple.xcode.CreatedByBuildSystem, true): No such file or directory (2)
2020-02-20 07:45:21.861 xcodebuild[25641:1753525] [MT] IDELogStore: Failed to open log store at /var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Logs/Test
2020-02-20 07:45:21.861 xcodebuild[25641:1753525] [MT] IDELogStore: Failed to open Test log store: Error Domain=IDEFoundationErrorDomain Code=1 "Unable to create log store directory at '/var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Logs/Test': (513) You don’t have permission to save the file “Test” in the folder “Logs”." UserInfo={NSLocalizedDescription=Unable to create log store directory at '/var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Logs/Test': (513) You don’t have permission to save the file “Test” in the folder “Logs”.}. User info: {
    NSLocalizedDescription = "Unable to create log store directory at '/var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Logs/Test': (513) You don\U2019t have permission to save the file \U201cTest\U201d in the folder \U201cLogs\U201d.";
}.
2020-02-20 07:45:21.928 xcodebuild[25641:1753525] [MT] DVTAssertions: Warning in /Library/Caches/com.apple.xbs/Sources/IDEFrameworks/IDEFrameworks-15715/IDEFoundation/Buildables/IDEWorkspaceArena.m:1131
Details:  Failed to create workspace arena at <DVTFilePath:0x7fdbf8e20e20:'/var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor'>: Error Domain=NSCocoaErrorDomain Code=513 "You don’t have permission to save the file “iTerm2-dheuvtkyqfmhzuajpjesvhziibor” in the folder “DerivedData”." UserInfo={NSFilePath=/var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor, NSUnderlyingError=0x7fdbf87f7380 {Error Domain=NSPOSIXErrorDomain Code=1 "Operation not permitted"}}
Object:   <IDEWorkspaceArena: 0x7fdbf8e19d00>
Method:   -createWorkspaceArenaFolderIfNecessary
Thread:   <NSThread: 0x7fdbf5f08ea0>{number = 1, name = main}
Please file a bug at https://feedbackassistant.apple.com with this warning message and any useful information you can provide.
Couldn't set atribute on intermediates directory: setxattr(/var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Build/Intermediates.noindex, com.apple.xcode.CreatedByBuildSystem, true): No such file or directory (2)
note: Using new build system
error: Build service could not start build operation: unknown error while handling message: fopen(/var/empty/Library/Developer/Xcode/DerivedData/iTerm2-dheuvtkyqfmhzuajpjesvhziibor/Build/Intermediates.noindex/XCBuildData/PIFCache/WORKSPACE@v11_mod=(null)_hash=55d4eab1408340487ce79f982b57c4f3_subobjects=3AC414873CF9794674FF8ACEF17C0BA8-Workspace.lock, wb): No such file or directory (2)
```
I don't know for sure whether it has to do with Catalina, but I never received these errors when using 10.14/Mojave.

**To Reproduce**
Steps to reproduce the behavior:
1. Install Nix on a Mac running Catalina. I used the instructions [here](https://github.com/NixOS/nix/issues/2925#issuecomment-539570232).
2. Attempt to install a package that has a source-based build for Darwin such as `iterm2`.

**Expected behavior**
The package should install or at least give me errors related to the build rather than Xcode/iOS simulator/permissions/etc. errors.

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.3.0, macOS 10.15.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixpkgs-20.09pre213040.f77e057cda6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
attribute: iterm2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80647
