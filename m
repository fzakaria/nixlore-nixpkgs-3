From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphite crashes on nixos-17.09
Date: Sat, 30 Sep 2017 20:12:46 +0000
Message-ID: <29961.c333333128@nixpkgs.nixlore.dev>
In-Reply-To: <29961@nixpkgs.nixlore.dev>
References: <29961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29961#issuecomment-333333128
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to upgrade graphite from 0.9.15 to 1.0.2 to see if that fixes things:
https://github.com/NixOS/nixpkgs/compare/release-17.09...LumiGuide:graphite-1.0.2_nixos-17.09-small.

Fortunately `graphiteWeb` now starts. However `localhost:7200` returns a web page with the following error:
```
Traceback (most recent call last):
  File "/nix/store/qgv2kf2zkdds8yq2zkv26npv7n8qjrln-python-2.7.14-env/lib/python2.7/site-packages/django/core/handlers/base.py", line 132, in get_response
    response = wrapped_callback(request, *callback_args, **callback_kwargs)
  File "/nix/store/qgv2kf2zkdds8yq2zkv26npv7n8qjrln-python-2.7.14-env/lib/python2.7/site-packages/opt/graphite/webapp/graphite/composer/views.py", line 35, in composer
    profile = getProfile(request)
  File "/nix/store/qgv2kf2zkdds8yq2zkv26npv7n8qjrln-python-2.7.14-env/lib/python2.7/site-packages/opt/graphite/webapp/graphite/user_util.py", line 22, in getProfile
    if request.user.is_authenticated():
  File "/nix/store/qgv2kf2zkdds8yq2zkv26npv7n8qjrln-python-2.7.14-env/lib/python2.7/site-packages/django/utils/functional.py", line 225, in inner
    self._setup()
  File "/nix/store/qgv2kf2zkdds8yq2zkv26npv7n8qjrln-python-2.7.14-env/lib/python2.7/site-packages/django/utils/functional.py", line 376, in _setup
    self._wrapped = self._setupfunc()
  File "/nix/store/qgv2kf2zkdds8yq2zkv26npv7n8qjrln-python-2.7.14-env/lib/python2.7/site-packages/django/contrib/auth/middleware.py", line 22, in <lambda>
    request.user = SimpleLazyObject(lambda: get_user(request))
  File "/nix/store/qgv2kf2zkdds8yq2zkv26npv7n8qjrln-python-2.7.14-env/lib/python2.7/site-packages/django/contrib/auth/middleware.py", line 10, in get_user
    request._cached_user = auth.get_user(request)
  File "/nix/store/qgv2kf2zkdds8yq2zkv26npv7n8qjrln-python-2.7.14-env/lib/python2.7/site-packages/django/contrib/auth/__init__.py", line 167, in get_user
    user_id = _get_user_session_key(request)
  File "/nix/store/qgv2kf2zkdds8yq2zkv26npv7n8qjrln-python-2.7.14-env/lib/python2.7/site-packages/django/contrib/auth/__init__.py", line 59, in _get_user_session_key
    return get_user_model()._meta.pk.to_python(request.session[SESSION_KEY])
  File "/nix/store/qgv2kf2zkdds8yq2zkv26npv7n8qjrln-python-2.7.14-env/lib/python2.7/site-packages/django/contrib/auth/__init__.py", line 150, in get_user_model
    return django_apps.get_model(settings.AUTH_USER_MODEL)
  File "/nix/store/qgv2kf2zkdds8yq2zkv26npv7n8qjrln-python-2.7.14-env/lib/python2.7/site-packages/django/apps/registry.py", line 199, in get_model
    self.check_models_ready()
  File "/nix/store/qgv2kf2zkdds8yq2zkv26npv7n8qjrln-python-2.7.14-env/lib/python2.7/site-packages/django/apps/registry.py", line 131, in check_models_ready
    raise AppRegistryNotReady("Models aren't loaded yet.")
AppRegistryNotReady: Models aren't loaded yet.
```
