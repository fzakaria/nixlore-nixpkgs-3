From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graphite crashes on nixos-17.09
Date: Sat, 30 Sep 2017 16:59:05 +0000
Message-ID: <29961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29961
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading nixpkgs to nixos-17.09-small I noticed that graphite crashes when started:
```
journalctl -b -u graphiteWeb
Sep 30 18:40:42 bassbox systemd[1]: Starting Graphite Web Interface...
Sep 30 18:40:42 bassbox systemd[1]: Started Graphite Web Interface.
Sep 30 18:40:42 bassbox waitress-serve[971]: Could not import graphite.local_settings, using defaults!
Sep 30 18:40:42 bassbox waitress-serve[971]: /nix/store/yx51c8waxp9jjvcbgxhshxkwbacfsdgh-python-2.7.14-env/lib/python2.7/site-packages/opt/graphite/webapp/graphite/settings.py:246: UserWarning: SECRET_KEY 
Sep 30 18:40:42 bassbox waitress-serve[971]:   warn('SECRET_KEY is set to an unsafe default. This should be set in local_settings.py for better security')
Sep 30 18:40:42 bassbox waitress-serve[971]: Traceback (most recent call last):
Sep 30 18:40:42 bassbox waitress-serve[971]:   File "/nix/store/kcd3r63jhdp0lp31zcc04lpfilgdv6ww-python2.7-waitress-0.8.9/bin/.waitress-serve-wrapped", line 12, in <module>
Sep 30 18:40:42 bassbox waitress-serve[971]:     sys.exit(run())
Sep 30 18:40:42 bassbox waitress-serve[971]:   File "/nix/store/kcd3r63jhdp0lp31zcc04lpfilgdv6ww-python2.7-waitress-0.8.9/lib/python2.7/site-packages/waitress/runner.py", line 211, in run
Sep 30 18:40:42 bassbox waitress-serve[971]:     app = app()
Sep 30 18:40:42 bassbox waitress-serve[971]:   File "/nix/store/yx51c8waxp9jjvcbgxhshxkwbacfsdgh-python-2.7.14-env/lib/python2.7/site-packages/django/core/handlers/wsgi.py", line 151, in __init__
Sep 30 18:40:42 bassbox waitress-serve[971]:     self.load_middleware()
Sep 30 18:40:42 bassbox waitress-serve[971]:   File "/nix/store/yx51c8waxp9jjvcbgxhshxkwbacfsdgh-python-2.7.14-env/lib/python2.7/site-packages/django/core/handlers/base.py", line 56, in load_middleware
Sep 30 18:40:42 bassbox waitress-serve[971]:     mw_class = import_string(middleware_path)
Sep 30 18:40:42 bassbox waitress-serve[971]:   File "/nix/store/yx51c8waxp9jjvcbgxhshxkwbacfsdgh-python-2.7.14-env/lib/python2.7/site-packages/django/utils/module_loading.py", line 20, in import_string
Sep 30 18:40:42 bassbox waitress-serve[971]:     module = import_module(module_path)
Sep 30 18:40:42 bassbox waitress-serve[971]:   File "/nix/store/2ap5wpmzb2l1cwmcmra5m28qq47ln7dh-python-2.7.14/lib/python2.7/importlib/__init__.py", line 37, in import_module
Sep 30 18:40:42 bassbox waitress-serve[971]:     __import__(name)
Sep 30 18:40:42 bassbox waitress-serve[971]:   File "/nix/store/yx51c8waxp9jjvcbgxhshxkwbacfsdgh-python-2.7.14-env/lib/python2.7/site-packages/django/contrib/auth/middleware.py", line 4, in <module>
Sep 30 18:40:42 bassbox waitress-serve[971]:     from django.contrib.auth.backends import RemoteUserBackend
Sep 30 18:40:42 bassbox waitress-serve[971]:   File "/nix/store/yx51c8waxp9jjvcbgxhshxkwbacfsdgh-python-2.7.14-env/lib/python2.7/site-packages/django/contrib/auth/backends.py", line 4, in <module>
Sep 30 18:40:42 bassbox waitress-serve[971]:     from django.contrib.auth.models import Permission
Sep 30 18:40:42 bassbox waitress-serve[971]:   File "/nix/store/yx51c8waxp9jjvcbgxhshxkwbacfsdgh-python-2.7.14-env/lib/python2.7/site-packages/django/contrib/auth/models.py", line 4, in <module>
Sep 30 18:40:42 bassbox waitress-serve[971]:     from django.contrib.auth.base_user import AbstractBaseUser, BaseUserManager
Sep 30 18:40:42 bassbox waitress-serve[971]:   File "/nix/store/yx51c8waxp9jjvcbgxhshxkwbacfsdgh-python-2.7.14-env/lib/python2.7/site-packages/django/contrib/auth/base_user.py", line 52, in <module>
Sep 30 18:40:42 bassbox waitress-serve[971]:     class AbstractBaseUser(models.Model):
Sep 30 18:40:42 bassbox waitress-serve[971]:   File "/nix/store/yx51c8waxp9jjvcbgxhshxkwbacfsdgh-python-2.7.14-env/lib/python2.7/site-packages/django/db/models/base.py", line 110, in __new__
Sep 30 18:40:42 bassbox waitress-serve[971]:     app_config = apps.get_containing_app_config(module)
Sep 30 18:40:42 bassbox waitress-serve[971]:   File "/nix/store/yx51c8waxp9jjvcbgxhshxkwbacfsdgh-python-2.7.14-env/lib/python2.7/site-packages/django/apps/registry.py", line 247, in get_containing_app_conf
Sep 30 18:40:42 bassbox waitress-serve[971]:     self.check_apps_ready()
Sep 30 18:40:42 bassbox waitress-serve[971]:   File "/nix/store/yx51c8waxp9jjvcbgxhshxkwbacfsdgh-python-2.7.14-env/lib/python2.7/site-packages/django/apps/registry.py", line 125, in check_apps_ready
Sep 30 18:40:42 bassbox waitress-serve[971]:     raise AppRegistryNotReady("Apps aren't loaded yet.")
Sep 30 18:40:42 bassbox waitress-serve[971]: django.core.exceptions.AppRegistryNotReady: Apps aren't loaded yet.
Sep 30 18:40:42 bassbox systemd[1]: graphiteWeb.service: Main process exited, code=exited, status=1/FAILURE
Sep 30 18:40:42 bassbox systemd[1]: graphiteWeb.service: Unit entered failed state.
Sep 30 18:40:42 bassbox systemd[1]: graphiteWeb.service: Failed with result 'exit-code'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29961
