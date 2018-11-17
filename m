From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add spruned application and nixos module
Date: Sat, 17 Nov 2018 20:43:11 +0000
Message-ID: <50382.rc234420713@nixpkgs.nixlore.dev>
In-Reply-To: <50382.rc233816530@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev> <50382.rc233816530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382#discussion_r234420713
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spruned.nix b/nixos/modules/services/networking/spruned.nix
> @@ -0,0 +1,60 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +
> +      # needs ping
> +      path = [ pkgs.iputils ];
> +
> +      serviceConfig = {
> +        Restart = "on-abort";
> +        ExecStart = "${pkgs.spruned}/bin/spruned ${cliArgs}";

I'm getting this when I try to run with DynamicUser:
```
Nov 17 12:42:17 monad systemd[1]: Started spruned service.
Nov 17 12:42:17 monad spruned[17804]: Failed to import the site module
Nov 17 12:42:17 monad spruned[17804]: Traceback (most recent call last):
Nov 17 12:42:17 monad spruned[17804]:   File "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/lib/python3.6/site.py", line 544, in <module>
Nov 17 12:42:17 monad spruned[17804]:     main()
Nov 17 12:42:17 monad spruned[17804]:   File "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/lib/python3.6/site.py", line 530, in main
Nov 17 12:42:17 monad spruned[17804]:     known_paths = addusersitepackages(known_paths)
Nov 17 12:42:17 monad spruned[17804]:   File "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/lib/python3.6/site.py", line 282, in addusersitepackages
Nov 17 12:42:17 monad spruned[17804]:     user_site = getusersitepackages()
Nov 17 12:42:17 monad spruned[17804]:   File "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/lib/python3.6/site.py", line 258, in getusersitepackages
Nov 17 12:42:17 monad spruned[17804]:     user_base = getuserbase() # this will also set USER_BASE
Nov 17 12:42:17 monad spruned[17804]:   File "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/lib/python3.6/site.py", line 248, in getuserbase
Nov 17 12:42:17 monad spruned[17804]:     USER_BASE = get_config_var('userbase')
Nov 17 12:42:17 monad spruned[17804]:   File "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/lib/python3.6/sysconfig.py", line 601, in get_config_var
Nov 17 12:42:17 monad spruned[17804]:     return get_config_vars().get(name)
Nov 17 12:42:17 monad spruned[17804]:   File "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/lib/python3.6/sysconfig.py", line 558, in get_config_vars
Nov 17 12:42:17 monad spruned[17804]:     _CONFIG_VARS['userbase'] = _getuserbase()
Nov 17 12:42:17 monad spruned[17804]:   File "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/lib/python3.6/sysconfig.py", line 205, in _getuserbase
Nov 17 12:42:17 monad spruned[17804]:     return joinuser("~", ".local")
Nov 17 12:42:17 monad spruned[17804]:   File "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/lib/python3.6/sysconfig.py", line 184, in joinuser
Nov 17 12:42:17 monad spruned[17804]:     return os.path.expanduser(os.path.join(*args))
Nov 17 12:42:17 monad spruned[17804]:   File "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/lib/python3.6/posixpath.py", line 249, in expanduser
Nov 17 12:42:17 monad spruned[17804]:     userhome = pwd.getpwuid(os.getuid()).pw_dir
Nov 17 12:42:17 monad spruned[17804]: KeyError: 'getpwuid(): uid not found: 61833'
Nov 17 12:42:17 monad systemd[1]: spruned.service: Main process exited, code=exited, status=1/FAILURE
Nov 17 12:42:17 monad systemd[1]: spruned.service: Failed with result 'exit-code'.
```
