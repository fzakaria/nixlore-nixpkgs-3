From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JupyterHub broken (ModuleNotFoundError)
Date: Fri, 29 Mar 2019 13:53:10 +0000
Message-ID: <58540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58540
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

JupyterHub seems to be broken.

### Steps to reproduce

Launch JupyterHub and sign in from the browser.
```
$ nix-shell -p "python3.withPackages (ps: with ps; [jupyterhub notebook])"

[nix-shell:~]$ jupyterhub
[I 2019-03-29 15:48:37.995 JupyterHub app:1673] Using Authenticator: jupyterhub.auth.PAMAuthenticator-0.9.4
[I 2019-03-29 15:48:37.995 JupyterHub app:1673] Using Spawner: jupyterhub.spawner.LocalProcessSpawner-0.9.4
[I 2019-03-29 15:48:37.998 JupyterHub app:1016] Loading cookie_secret from /home/jluttine/jupyterhub_cookie_secret
[I 2019-03-29 15:48:38.016 JupyterHub proxy:431] Generating new CONFIGPROXY_AUTH_TOKEN
[W 2019-03-29 15:48:38.017 JupyterHub app:1173] No admin users, admin interface will be unavailable.
[W 2019-03-29 15:48:38.017 JupyterHub app:1174] Add any administrative users to `c.Authenticator.admin_users` in config.
[I 2019-03-29 15:48:38.017 JupyterHub app:1201] Not using whitelist. Any authenticated user will be allowed.
[I 2019-03-29 15:48:38.052 JupyterHub app:1855] Hub API listening on http://127.0.0.1:8081/hub/
[W 2019-03-29 15:48:38.054 JupyterHub proxy:565] Running JupyterHub without SSL.  I hope there is SSL termination happening somewhere else...
[I 2019-03-29 15:48:38.054 JupyterHub proxy:567] Starting proxy @ http://:8000
15:48:38.204 [ConfigProxy] info: Proxying http://*:8000 to (no default)
15:48:38.207 [ConfigProxy] info: Proxy API at http://127.0.0.1:8001/api/routes
15:48:38.326 [ConfigProxy] info: 200 GET /api/routes 
[I 2019-03-29 15:48:38.326 JupyterHub proxy:301] Checking routes
[I 2019-03-29 15:48:38.326 JupyterHub proxy:370] Adding default route for Hub: / => http://127.0.0.1:8081
15:48:38.329 [ConfigProxy] info: Adding route / -> http://127.0.0.1:8081
15:48:38.330 [ConfigProxy] info: 201 POST /api/routes/ 
[I 2019-03-29 15:48:38.330 JupyterHub app:1912] JupyterHub is now running at http://:8000
[I 2019-03-29 15:48:48.134 JupyterHub log:158] 302 GET / -> /hub (@127.0.0.1) 0.74ms
[I 2019-03-29 15:48:48.196 JupyterHub log:158] 302 GET /hub -> /hub/ (jluttine@127.0.0.1) 0.62ms
[I 2019-03-29 15:48:48.211 JupyterHub log:158] 302 GET /hub/ -> /user/jluttine/ (jluttine@127.0.0.1) 13.70ms
[I 2019-03-29 15:48:48.224 JupyterHub log:158] 302 GET /user/jluttine/ -> /hub/user/jluttine/ (@127.0.0.1) 2.01ms
[W 2019-03-29 15:48:48.312 JupyterHub auth:642] Failed to open PAM session for jluttine: [PAM Error 3] Error in service module
[W 2019-03-29 15:48:48.312 JupyterHub auth:643] Disabling PAM sessions from now on.
[I 2019-03-29 15:48:48.327 JupyterHub spawner:1100] Spawning jupyterhub-singleuser --port=49063
Failed to set groups [Errno 1] Operation not permitted
Traceback (most recent call last):
  File "/nix/store/ghjp7c799wsvbhw67a2w9095nzwxqg76-python3.7-jupyterhub-0.9.4/lib/python3.7/site-packages/jupyterhub/singleuser.py", line 19, in <module>
    import notebook
ModuleNotFoundError: No module named 'notebook'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/ghjp7c799wsvbhw67a2w9095nzwxqg76-python3.7-jupyterhub-0.9.4/bin/.jupyterhub-singleuser-wrapped", line 4, in <module>
    from jupyterhub.singleuser import main
  File "/nix/store/ghjp7c799wsvbhw67a2w9095nzwxqg76-python3.7-jupyterhub-0.9.4/lib/python3.7/site-packages/jupyterhub/singleuser.py", line 21, in <module>
    raise ImportError("JupyterHub single-user server requires notebook >= 4.0")
ImportError: JupyterHub single-user server requires notebook >= 4.0
[W 2019-03-29 15:48:58.272 JupyterHub web:1667] 500 GET /hub/user/jluttine/ (127.0.0.1): Spawner failed to start [status=1]. The logs for jluttine may contain details.
[E 2019-03-29 15:48:58.306 JupyterHub log:150] {
      "Host": "127.0.0.1:8081",
      "User-Agent": "Mozilla/5.0 (X11; Linux x86_64; rv:65.0) Gecko/20100101 Firefox/65.0",
      "Accept": "text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,*/*;q=0.8",
      "Accept-Language": "en-US,en;q=0.5",
      "Accept-Encoding": "gzip, deflate",
      "Connection": "keep-alive",
      "Cookie": "<censored>",
      "Upgrade-Insecure-Requests": "1"
```
## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.103, NixOS, 19.09.git.1233c8d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58540
