From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.passlib: 1.6.2 -> 1.6.5
Date: Thu, 27 Oct 2016 17:11:42 +0000
Message-ID: <19932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19932
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A new python package `conan` needs this update.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Only `keystone` need this package. It starts successfully:

```
[20:08] igor@nixos-pc nixpkgs (passlib *) $ /run/user/1000/nox-review-98f6fs_p/result-3/bin/keystone-all --config-dir /run/user/1000/nox-review-98f6fs_p/result-3/etc/
2016-10-27 20:08:36.795 7240 WARNING root [-] Running keystone via eventlet is deprecated as of Kilo in favor of running in a WSGI server (e.g. mod_wsgi). Support for keystone under eventlet will be removed in the "M"-Release.
2016-10-27 20:08:36.796 7240 INFO keystone.common.environment.eventlet_server [-] Starting keystone-all on 0.0.0.0:35357
2016-10-27 20:08:36.796 7240 INFO oslo_service.service [-] Starting 8 workers
2016-10-27 20:08:36.798 7240 INFO oslo_service.service [-] Started child 7245
2016-10-27 20:08:36.800 7245 INFO eventlet.wsgi.server [-] (7245) wsgi starting up on http://0.0.0.0:35357/
2016-10-27 20:08:36.801 7240 INFO oslo_service.service [-] Started child 7246
2016-10-27 20:08:36.803 7246 INFO eventlet.wsgi.server [-] (7246) wsgi starting up on http://0.0.0.0:35357/
2016-10-27 20:08:36.803 7240 INFO oslo_service.service [-] Started child 7247
2016-10-27 20:08:36.805 7247 INFO eventlet.wsgi.server [-] (7247) wsgi starting up on http://0.0.0.0:35357/
2016-10-27 20:08:36.806 7240 INFO oslo_service.service [-] Started child 7248
2016-10-27 20:08:36.807 7248 INFO eventlet.wsgi.server [-] (7248) wsgi starting up on http://0.0.0.0:35357/
2016-10-27 20:08:36.808 7240 INFO oslo_service.service [-] Started child 7249
2016-10-27 20:08:36.810 7249 INFO eventlet.wsgi.server [-] (7249) wsgi starting up on http://0.0.0.0:35357/
2016-10-27 20:08:36.810 7240 INFO oslo_service.service [-] Started child 7250
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19932
base-commit: 334d8705d5481ad8e9cc70fbb2d3372bbc4b9de0
