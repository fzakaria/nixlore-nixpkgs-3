From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xmobar - needs a patch to use the DateZone plugin
Date: Sun, 10 Nov 2019 10:05:49 +0000
Message-ID: <73152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73152
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using the DateZone plugin, xmobar is unable to render the plugin because the path to the timezone files is [hard-coded](https://github.com/jaor/xmobar/blob/master/src/Xmobar/Plugins/DateZone.hs#L66):

`timeZone <- getTimeZoneSeriesFromOlsonFile ("/usr/share/zoneinfo/" ++ z)`

For example, if the plugin is configured as follows:

`Run DateZone "%b %d %I:%M %p" "" "US/Eastern" "estdate" 10`

Instead of displaying the time according to the US/Eastern timezone, xmobar displays "Updating..."

**To Reproduce**
Steps to reproduce the behavior:
1. Install xmobar
2. Create an $HOME/.xmobarrc with the following content:
```
Config
{ commands =
  [ Run DateZone "%b %d %I:%M %p" "" "US/Eastern" "estdate" 10 ]
, template = "}{ %estdate% " 
}
```
3. Execute `xmobar`

**Expected behavior**
The date/time in the US/Eastern timezone should be displayed.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.82, NixOS, 20.03.git.d2d009f (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-19.09pre172038.5d3fd3674a6"`
 - nixpkgs: `/home/emmanuel/projects/nixpkgs`

Note: I build NixOS from a Git checkout, not from a channel.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73152
