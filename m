From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] RFC: Separate profiles
Date: Sun, 17 Dec 2017 21:13:19 +0000
Message-ID: <32776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32776
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In the `nixos/modules` folder, it's not always clear what file is meant to be used in an module imports. I call those modules "profiles". Those mutate the system config without a mkEnableOption or similar and generally need to be scrutinized as they may clash with other profiles.

To make that separation cleaner, I propose to move them to a new `nixos/profiles` folder. It will make it more evident that they can be imported, and will also expose how many of those exists by not being hidden between the other nixos module files.

This is just a start, there are actually more files that are not in the nixos/modules/modules-list:
```
modules/testing/minimal-kernel.nix
modules/testing/test-instrumentation.nix
modules/tasks/filesystems/glusterfs.nix
modules/programs/nylas-mail.nix
modules/programs/virtualbox.nix
modules/services/networking/aria2.nix
modules/services/networking/keepalived/virtual-ip-options.nix
modules/services/networking/keepalived/vrrp-options.nix
modules/services/networking/nghttpx/frontend-params-submodule.nix
modules/services/networking/nghttpx/backend-submodule.nix
modules/services/networking/nghttpx/server-options.nix
modules/services/networking/nghttpx/nghttpx-options.nix
modules/services/networking/nghttpx/frontend-submodule.nix
modules/services/networking/nghttpx/tls-submodule.nix
modules/services/networking/nghttpx/backend-params-submodule.nix
modules/services/x11/window-managers/pekwm.nix
modules/services/x11/window-managers/openbox.nix
modules/services/x11/window-managers/windowmaker.nix
modules/services/x11/window-managers/i3.nix
modules/services/x11/window-managers/2bwm.nix
modules/services/x11/window-managers/exwm.nix
modules/services/x11/window-managers/clfswm.nix
modules/services/x11/window-managers/mwm.nix
modules/services/x11/window-managers/spectrwm.nix
modules/services/x11/window-managers/dwm.nix
modules/services/x11/window-managers/jwm.nix
modules/services/x11/window-managers/ratpoison.nix
modules/services/x11/window-managers/stumpwm.nix
modules/services/x11/window-managers/qtile.nix
modules/services/x11/window-managers/sawfish.nix
modules/services/x11/window-managers/fvwm.nix
modules/services/x11/window-managers/afterstep.nix
modules/services/x11/window-managers/oroborus.nix
modules/services/x11/window-managers/notion.nix
modules/services/x11/window-managers/evilwm.nix
modules/services/x11/window-managers/herbstluftwm.nix
modules/services/x11/desktop-managers/maxx.nix
modules/services/x11/desktop-managers/xterm.nix
modules/services/x11/desktop-managers/gnome3.nix
modules/services/x11/desktop-managers/mate.nix
modules/services/x11/desktop-managers/plasma5.nix
modules/services/x11/desktop-managers/lumina.nix
modules/services/x11/desktop-managers/enlightenment.nix
modules/services/x11/desktop-managers/kodi.nix
modules/services/x11/desktop-managers/xfce.nix
modules/services/x11/desktop-managers/lxqt.nix
modules/services/x11/desktop-managers/none.nix
modules/services/x11/terminal-server.nix
modules/services/x11/display-managers/lightdm-greeters/gtk.nix
modules/services/databases/cassandra.nix
modules/services/databases/rethinkdb.nix
modules/services/web-servers/nginx/vhost-options.nix
modules/services/web-servers/nginx/location-options.nix
modules/services/web-servers/phpfpm/pool-options.nix
modules/services/web-servers/apache-httpd/tomcat-connector.nix
modules/services/web-servers/apache-httpd/phabricator.nix
modules/services/web-servers/apache-httpd/wordpress.nix
modules/services/web-servers/apache-httpd/owncloud.nix
modules/services/web-servers/apache-httpd/mercurial.nix
modules/services/web-servers/apache-httpd/foswiki.nix
modules/services/web-servers/apache-httpd/mediawiki.nix
modules/services/web-servers/apache-httpd/limesurvey.nix
modules/services/web-servers/apache-httpd/per-server-options.nix
modules/services/web-servers/apache-httpd/zabbix.nix
modules/services/web-servers/apache-httpd/trac.nix
modules/services/misc/gitit.nix
modules/services/misc/taskserver/default.nix
modules/services/hardware/sane_extra_backends/brscan4.nix
modules/services/hardware/sane_extra_backends/brscan4_etc_files.nix
modules/services/monitoring/dd-agent/dd-agent-defaults.nix
modules/system/boot/systemd-unit-options.nix
modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix
modules/system/boot/loader/generic-extlinux-compatible/default.nix
modules/system/boot/systemd-lib.nix
modules/system/activation/no-clone.nix
modules/hardware/video/radeon.nix
modules/hardware/network/smc-2632w/default.nix
modules/hardware/network/zydas-zd1211.nix
modules/hardware/network/intel-2200bg.nix
modules/hardware/network/broadcom-43xx.nix
modules/virtualisation/nova-config.nix
modules/virtualisation/azure-bootstrap-blobs.nix
modules/virtualisation/brightbox-config.nix
modules/virtualisation/brightbox-image.nix
modules/virtualisation/azure-image.nix
modules/virtualisation/openstack/common.nix
modules/virtualisation/ec2-data.nix
modules/virtualisation/xen-domU.nix
modules/virtualisation/azure-config.nix
modules/virtualisation/google-compute-config.nix
modules/virtualisation/virtualbox-image.nix
modules/virtualisation/amazon-init.nix
modules/virtualisation/qemu-vm.nix
modules/virtualisation/google-compute-image.nix
modules/virtualisation/docker-image.nix
modules/virtualisation/azure-config-user.nix
modules/virtualisation/amazon-image.nix
modules/virtualisation/gce-images.nix
modules/virtualisation/ec2-amis.nix
modules/virtualisation/azure-common.nix
modules/virtualisation/grow-partition.nix
modules/virtualisation/azure-images.nix
modules/virtualisation/lxc-container.nix
modules/virtualisation/azure-agent.nix
modules/virtualisation/nova.nix
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32776
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
