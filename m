From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-studio crashes when launched from the application launcher or krunner on Plasma
Date: Wed, 08 Apr 2020 07:28:20 +0000
Message-ID: <84692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84692
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Attempting to launch OBS from the Application Launcher results in an error that says "Failed to initialise video. Your GPU may not be supported, or your graphics drivers may need to be updated."

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.obs-studio`
2. Application Launcher -> OBS Studio or Application Launcher -> Run obs
3. It crashes

**Expected behavior**
Not crashing

**Screenshots**
![image](https://user-images.githubusercontent.com/10761079/78756219-bc479400-797a-11ea-8484-279aa18b97b4.png)

**Additional context**
Running OBS via "Run in terminal window" works fine.

Logs with list of environment variables: <https://gist.github.com/jakobrs/8800492df1c8ed17ca9593dabe34c315>. The environment variables that are different are:
* GST_PLUGIN_PATH_1_0
* GTK2_RC_FILES
* GTK_RC_FILES
* KONSOLE_DBUS_SERVICE
* KONSOLE_DBUS_SESSION
* KONSOLE_DBUS_WINDOW
* KONSOLE_PROFILE_NAME
* KONSOLE_VERSION
* PULSE_PROP_OVERRIDE_application.icon_name
* PULSE_PROP_OVERRIDE_application.name
* PULSE_PROP_OVERRIDE_application.version
* PROFILEHOME
* QML2_IMPORT_PATH
* QT_PLUGIN_PATH
* SHELL_SESSION_ID
* TERM
* XAUTHORITY
* WINDOWID
* XDG_CONFIG_DIRS
* XDG_DATA_DIRS

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.2, NixOS, 19.09.2350.d011e474945 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2370.e10c65cdb35, nixos-20.03-20.03beta1155.29eddfc36d7, nixos-unstable-20.09pre220217.39247f8d04c, nixos-unstable-small-20.09pre220496.d7b98129fea"`
 - channels(jakob): `"nixpkgs-20.09pre219796.f601ab37c2f"`
 - nixpkgs: `/home/jakob/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: obs-studio
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84692
