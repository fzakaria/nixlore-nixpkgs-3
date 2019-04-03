From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell or nix-build in systemd service puts processes in wrong cgroup
Date: Wed, 03 Apr 2019 08:21:50 +0000
Message-ID: <58913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58913
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have written a systemd service that runs JupyterHub server which launches JupyterLab servers for users when they log in via JupyterHub web interface. I wanted to make it so that the environment in which the JupyterLab is run, is determined *run-time* by building the environment specified in the user's directory and then launching JupyterLab from this environment. This way each user can modify their own environments independently and without the need to re-build NixOS. My problem is that `systemctl stop jupyterhub` doesn't kill the JupyterHub server and the JupyterLab servers because their cgroup is different for some reason. I asked from systemd folks and they had no idea what's going on.


### Steps to reproduce

I have this kind of configuration in my NixOS:

```
let

  spawnJupyterLab = pkgs.writeScript "spawn-jupyterlab" ''
    #!/bin/sh
    set -x
    cd $HOME
    ${pkgs.nix}/bin/nix-build \
      -I nixpkgs=${pkgs.path} \
      -A analytics \
      --out-link result
    result/bin/jupyter-labhub $*
  '';

in {

  systemd.services.jupyterhub = {
    description = "Jupyter Hub";
    after = [ "network.target" ];
    wantedBy = [ "multi-user.target" ];
    script = ''
      ${penv}/bin/jupyterhub --Spawner.cmd='${spawnJupyterLab}'
    '';
  };

}
```

When this service is started, I can see everything looking fine with `systemctl status jupyterhub`:

```
● jupyterhub.service - Jupyter Hub
   Loaded: loaded (/nix/store/p0rmchxmlc09d3805lz87hn1hc9dq0sa-unit-jupyterhub.service/jupyterhub.service; enabled; vendor preset: enabled)
   Active: active (running) since Wed 2019-04-03 11:07:18 EEST; 2s ago
 Main PID: 25933 (6vvw1bxrsp86z0s)
    Tasks: 11 (limit: 4915)
   Memory: 58.9M
   CGroup: /system.slice/jupyterhub.service
           ├─25933 /nix/store/53wi068kjrqfr2j0hzcxhbw2xaa990jr-bash-4.4-p23/bin/bash -e /nix/store/6vvw1bxrsp86z0sb109bhcb1k02qdxzz-unit-script-jupyterhub-start
           ├─25934 /nix/store/yv4pzx3lxk3lscq0pw3hqzs7k4x76xsm-python3-3.7.2/bin/python3.7 /nix/store/hrfr7sivp63qh5gb044220wyk0npb2a7-python3.7-jupyterhub-0.9.4/bin/.jupyterhub-wrapped --Spawner.cmd=/nix/store/k7hfgr0b0mxdasx1p1sw3r99kdq>
           └─25938 /nix/store/b5bwv2qhfi1nif0s98yxfl39klqgzvvg-nodejs-10.15.0/bin/node /nix/store/s0p6v6n1i8fn06595q9bc044xmdl7z69-node-configurable-http-proxy-4.0.1/bin/configurable-http-proxy --ip --port 8000 --api-ip 127.0.0.1 --api-po>
```

However, when I open `localhost:8000` in my browser and log in, then the jupyterhub process is dropped from the service cgroup:

```
● jupyterhub.service - Jupyter Hub
   Loaded: loaded (/nix/store/p0rmchxmlc09d3805lz87hn1hc9dq0sa-unit-jupyterhub.service/jupyterhub.service; enabled; vendor preset: enabled)
   Active: active (running) since Wed 2019-04-03 11:07:18 EEST; 32s ago
 Main PID: 25933 (6vvw1bxrsp86z0s)
    Tasks: 8 (limit: 4915)
   Memory: 63.9M
   CGroup: /system.slice/jupyterhub.service
           ├─25933 /nix/store/53wi068kjrqfr2j0hzcxhbw2xaa990jr-bash-4.4-p23/bin/bash -e /nix/store/6vvw1bxrsp86z0sb109bhcb1k02qdxzz-unit-script-jupyterhub-start
           └─25938 /nix/store/b5bwv2qhfi1nif0s98yxfl39klqgzvvg-nodejs-10.15.0/bin/node /nix/store/s0p6v6n1i8fn06595q9bc044xmdl7z69-node-configurable-http-proxy-4.0.1/bin/configurable-http-proxy --ip --port 8000 --api-ip 127.0.0.1 --api-po>
```

I can still see the process running along with the just created JupyterLab processes:

```
$ ps ax | grep jupyter
25933 ?        Ss     0:00 /nix/store/53wi068kjrqfr2j0hzcxhbw2xaa990jr-bash-4.4-p23/bin/bash -e /nix/store/6vvw1bxrsp86z0sb109bhcb1k02qdxzz-unit-script-jupyterhub-start
25934 ?        Sl     0:00 /nix/store/yv4pzx3lxk3lscq0pw3hqzs7k4x76xsm-python3-3.7.2/bin/python3.7 /nix/store/hrfr7sivp63qh5gb044220wyk0npb2a7-python3.7-jupyterhub-0.9.4/bin/.jupyterhub-wrapped --Spawner.cmd=/nix/store/k7hfgr0b0mxdasx1p1sw3r99kdqbv6l6-spawn-jupyterlab
25952 ?        Ss     0:00 /bin/sh /nix/store/k7hfgr0b0mxdasx1p1sw3r99kdqbv6l6-spawn-jupyterlab --port=59039
30622 ?        Sl     0:01 /nix/store/yv4pzx3lxk3lscq0pw3hqzs7k4x76xsm-python3-3.7.2/bin/python3.7 /nix/store/7c8nfbqr32fgxhfr6fi7jdp9r7n1w9f0-python3.7-jupyterlab-0.35.4/bin/.jupyter-labhub-wrapped --port=59039
30643 ?        Ssl    0:00 /nix/store/yv4pzx3lxk3lscq0pw3hqzs7k4x76xsm-python3-3.7.2/bin/python3.7 -m ipykernel_launcher -f /home/jluttine/.local/share/jupyter/runtime/kernel-fb130db2-417b-4126-99e2-9c9998b06286.json
30683 pts/4    S+     0:00 grep jupyter
```

If I now run `systemctl stop jupyterhub`, all those processes that aren't part of the service cgroup stay alive. What's going on? Why don't all these processes get into the same cgroup?

It has something to do with doing `nix-build` and launching JupyterLab from that built environment because without that kind of trickery, everything works fine if JupyterLab is launched from the same static environment that in which JupyterHub is running.


## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.103, NixOS, 19.09.git.1c4e204 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58913
