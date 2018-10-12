From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: conkeror doesn't work
Date: Fri, 12 Oct 2018 19:45:22 +0000
Message-ID: <48285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48285
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On running `conkeror` I get:

```
1539373159135	addons.xpi	WARN	List of valid built-in add-ons could not be parsed.: [Exception... "Component returned failure code: 0x80520012 (NS_ERROR_FILE_NOT_FOUND) [nsIXPCComponents_Utils.readUTF8URI]"  nsresult: "0x80520012 (NS_ERROR_FILE_NOT_FOUND)"  location: "JS frame :: resource://gre/modules/addons/XPIProvider.jsm :: _readAddons :: line 6411"  data: no] Stack trace: _readAddons()@resource://gre/modules/addons/XPIProvider.jsm:6411
getAddonLocations()@resource://gre/modules/addons/XPIProvider.jsm:6072
getInstallState()@resource://gre/modules/addons/XPIProvider.jsm:1592
checkForChanges()@resource://gre/modules/addons/XPIProvider.jsm:3228
startup()@resource://gre/modules/addons/XPIProvider.jsm:2194
callProvider()@resource://gre/modules/AddonManager.jsm:253
_startProvider()@resource://gre/modules/AddonManager.jsm:728
startup()@resource://gre/modules/AddonManager.jsm:892
startup()@resource://gre/modules/AddonManager.jsm:2976
observe()@jar:file:///nix/store/4gh765kyzs7yany5hvr2q1c84klzvmj9-firefox-esr-unwrapped-60.2.2esr/lib/firefox/omni.ja!/components/addonManager.js:63
JavaScript error: file:///nix/store/c0d051c4m718n4q8wnj3d74ns572dmqi-conkeror-1.0.4/libexec/conkeror/components/application.js, line 164: SyntaxError: missing ) after catch
JavaScript error: file:///nix/store/c0d051c4m718n4q8wnj3d74ns572dmqi-conkeror-1.0.4/libexec/conkeror/components/command-line.js, line 21: NS_ERROR_XPC_GS_RETURNED_FAILURE: Component returned failure code: 0x80570016 (NS_ERROR_XPC_GS_RETURNED_FAILURE) [nsIJSCID.getService]
JavaScript strict warning: resource://gre/modules/ProfileAge.jsm, line 201: ReferenceError: reference to undefined property "reset"
*** UTM:SVC TimerManager:registerTimer called after profile-before-change notification. Ignoring timer registration for id: telemetry_modules_ping
```

### Steps to reproduce

Add `nixpkgs.conkeror` to `environment.systemPackages` and run`conkeror`.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.18, NixOS, 18.09.821.4dd9cd3f69e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(lev): `""`
 - channels(root): `"nixos-18.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48285
