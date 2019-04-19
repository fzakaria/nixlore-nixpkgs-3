From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: use nginxfmt and gixy
Date: Fri, 19 Apr 2019 06:03:55 +0000
Message-ID: <57979.c484776758@nixpkgs.nixlore.dev>
In-Reply-To: <57979@nixpkgs.nixlore.dev>
References: <57979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57979#issuecomment-484776758
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jb55 need full log. Example:
```
building all machine configurations...
unpacking 'https://github.com/nix-community/NUR/archive/master.tar.gz'...
these derivations will be built:
  /nix/store/vg217jgnrfmm2kk9nk10rjvbvnqhavk7-nginx.conf.drv
  /nix/store/4k3hn2nvgf21bx551iq0zzf3ib4vl9a5-unit-script-nginx-pre-start.drv
  /nix/store/csixd8qnkwy9llqard5gpilxd52234hb-unit-nginx.service.drv
  /nix/store/z2r5caxs8g0d98ibx8mf779rm5s7l1mm-system-units.drv
  /nix/store/gsjrv7d56f8ipf98bqv95ad5ln420lx0-etc.drv
  /nix/store/wgfp73fldfzcsp8n20ii2yc9mi8wwfmy-nixos-system-my_site-19.09pre176321.4c4ad72a43c.drv
  /nix/store/56wkdkff2w42zfx2063sg978idh0g2s8-nixops-machines.drv
building '/nix/store/vg217jgnrfmm2kk9nk10rjvbvnqhavk7-nginx.conf.drv'...

==================== Results ===================

>> Problem: [http_splitting] Possible HTTP-Splitting vulnerability.
Severity: HIGH
Description: Using variables that can contain "\n" or "\r" may lead to http injection.
Additional info: https://github.com/yandex/gixy/blob/master/docs/en/plugins/httpsplitting.md
Reason: At least variable "$uri" can contain "\n"
Pseudo config:

server {
        server_name my_site;

        location @backend_prober {
                proxy_pass http://nginx-unit-13/$uri?args;
        }
}

==================== Summary ===================
Total issues:
    Unspecified: 0
    Low: 0
    Medium: 0
    High: 1

builder for '/nix/store/vg217jgnrfmm2kk9nk10rjvbvnqhavk7-nginx.conf.drv' failed with exit code 1
cannot build derivation '/nix/store/csixd8qnkwy9llqard5gpilxd52234hb-unit-nginx.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z2r5caxs8g0d98ibx8mf779rm5s7l1mm-system-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gsjrv7d56f8ipf98bqv95ad5ln420lx0-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wgfp73fldfzcsp8n20ii2yc9mi8wwfmy-nixos-system-my_site-19.09pre176321.4c4ad72a43c.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/56wkdkff2w42zfx2063sg978idh0g2s8-nixops-machines.drv': 1 dependencies couldn't be built
error: build of '/nix/store/56wkdkff2w42zfx2063sg978idh0g2s8-nixops-machines.drv' failed
Traceback (most recent call last):
  File "/nix/store/dmcxlqi7fwb4jws8c1qrzncfvqibvp0m-nixops-1.6.1/bin/..nixops-wrapped-wrapped", line 990, in <module>
    args.op()
  File "/nix/store/dmcxlqi7fwb4jws8c1qrzncfvqibvp0m-nixops-1.6.1/bin/..nixops-wrapped-wrapped", line 411, in op_deploy
    max_concurrent_activate=args.max_concurrent_activate)
  File "/nix/store/dmcxlqi7fwb4jws8c1qrzncfvqibvp0m-nixops-1.6.1/lib/python2.7/site-packages/nixops/deployment.py", line 1056, in deploy
    self.run_with_notify('deploy', lambda: self._deploy(**kwargs))
  File "/nix/store/dmcxlqi7fwb4jws8c1qrzncfvqibvp0m-nixops-1.6.1/lib/python2.7/site-packages/nixops/deployment.py", line 1045, in run_with_notify
    f()
  File "/nix/store/dmcxlqi7fwb4jws8c1qrzncfvqibvp0m-nixops-1.6.1/lib/python2.7/site-packages/nixops/deployment.py", line 1056, in <lambda>
    self.run_with_notify('deploy', lambda: self._deploy(**kwargs))
  File "/nix/store/dmcxlqi7fwb4jws8c1qrzncfvqibvp0m-nixops-1.6.1/lib/python2.7/site-packages/nixops/deployment.py", line 996, in _deploy
    self.configs_path = self.build_configs(dry_run=dry_run, repair=repair, include=include, exclude=exclude)
  File "/nix/store/dmcxlqi7fwb4jws8c1qrzncfvqibvp0m-nixops-1.6.1/lib/python2.7/site-packages/nixops/deployment.py", line 664, in build_configs
    raise Exception("unable to build all machine configurations")
Exception: unable to build all machine configurations

```
