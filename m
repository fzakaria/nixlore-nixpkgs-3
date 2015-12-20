From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtmanager: display autoscaling cannot be activated
Date: Sun, 20 Dec 2015 14:32:15 +0000
Message-ID: <11845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11845
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Start `virt-manager`

   ```
   ~/ $ virt-manager --debug
   [Sun, 20 Dec 2015 15:23:14 virt-manager 13819] DEBUG (cli:256) Launched with command line: virt-manager --debug
   [Sun, 20 Dec 2015 15:23:14 virt-manager 13819] DEBUG (.virt-manager-wrapped:144) virt-manager version: 1.3.1
   [Sun, 20 Dec 2015 15:23:14 virt-manager 13819] DEBUG (.virt-manager-wrapped:145) virtManager import: <module 'virtManager' from '/nix/store/ipz4vya2hb0z7vls2vr2pf8ixh327kfh-virt-manager-1.3.1/share/virt-manager/virtManager/__init__.pyc'>
   (...)
   ```
2. Connect to a local user session
3. (Create and) Start a VM that uses spice for displaying the graphical console
4. Double-click the VM (Opens the console view)
5. Click `View -> Scale Display -> Auto Resize VM in with window` and notice that it doesn't have an effect.

   ```
   [Sun, 20 Dec 2015 15:23:14 virt-manager 13819] DEBUG (.virt-manager-wrapped:204) GTK version: 3.18.5
   
   (virt-manager:13819): dconf-WARNING **: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
   
   (virt-manager:13819): dconf-WARNING **: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
   ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11845
