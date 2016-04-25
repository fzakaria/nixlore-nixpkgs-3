From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: seahorse: couldn't add keyring - no such secret collection at path: /
Date: Mon, 25 Apr 2016 07:29:25 +0000
Message-ID: <14966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14966
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When installing and starting seahorse, it will display the following error, which includes the warning about saving all application settings in memory only, since GSettings does not work properly.

> seahorse 
> GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
> Xlib:  extension "GLX" missing on display ":0.0".
> *\* (seahorse:17980): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
> seahorse-Message: DNS-SD initialization failed: Daemon not running
> seahorse-Message: unsupported key server uri scheme: ldap

To solve the GSettings warning, I've set the `--prefix GIO_EXTRA_MODULES : "${gnome3.dconf}/lib/gio/modules"` as documented at #5433. After restarting seahorse it will no longer complain about the GSettings.

> /nix/store/j1967vbm6zisc09lf0bd44wz6dqs5sby-seahorse-3.18.0/bin/seahorse
> Xlib:  extension "GLX" missing on display ":0.0".
> *\* (seahorse:17481): WARNING *_: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
> seahorse-Message: DNS-SD initialization failed: Daemon not running
> seahorse-Message: unsupported key server uri scheme: ldap
> (seahorse:17481): dconf-WARNING *_: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

The problem is that after starting seahorse, there is no default keyring. We can try to create new password keyring by choosing the 'Password Keyring' option as presented below.

![seahorse1](https://cloud.githubusercontent.com/assets/1753498/14776507/4905c3de-0ac7-11e6-9b16-46ec0dd44e2d.png)

However adding a new password keyring results in the following error.

![seahorse2](https://cloud.githubusercontent.com/assets/1753498/14776529/60f8afba-0ac7-11e6-8f32-64da16ecf938.png)

It's normally the case that password keyring is created under ~/.gnome2/keyrings, which is a folder that is currently created and has valid permissions.

> ls -ld ~/.gnome2/keyrings
> drwx------ 2 user user 6 Apr 24 23:49 /home/user/.gnome2/keyrings

We should try to determine why the default keyring is not created, but even if it isn't created by default, we can always create it manually. More importantly, we have to discover why we're unable to create a new password keyring.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14966
