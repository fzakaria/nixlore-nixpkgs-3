From: "jamescostian" <jamescostian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker + Kubernetes = no default bridge, commands fail
Date: Sat, 12 Oct 2019 15:43:53 +0000
Message-ID: <71040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71040
X-GitHub-Login: jamescostian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I set up k8s and docker, and noticed that when running in a docker container, I could not connect to the internet. If I set `--net=host` for `docker run` or `--network=host` for `docker build`, then I can access the internet within containers. When I disabled k8s, accessing the internet from docker worked without any extra configuration. It is worth noting that the `docker0` interface appears in ifconfig when k8s is disabled, but not when k8s is enabled, however, [this appears to be on purpose](https://github.com/NixOS/nixpkgs/blob/d86574b2e75af99678c0a3b29926b8d081a112d4/nixos/modules/services/cluster/kubernetes/default.nix#L227-L228).

**To Reproduce**
In `configuration.nix` you need to have docker and k8s:
```nix
  services.kubernetes = {
    roles = [ "master" "node" ];
    masterAddress = "localhost";
  };
  virtualisation.docker.enable = true;
```

Then `nixos-rebuild switch` and run `sudo docker run -it --rm debian /usr/bin/ping 1.1.1.1` and you will see `connect: Network is unreachable`

**Expected behavior**
I expect kubernetes and docker to both work when they are both enabled

**Additional context**
I tried `export DOCKER_OPTS="--net=host"` but it didn't fix things. I also looked through all the relevant GitHub issues and the online manual, none helped. Google wasn't helpful either. The best I could find was [a slide shown in a youtube video](https://youtu.be/XgZWbrBLP4I?t=1795), which seemed to acknowledge the lack of a bridge interface for docker. Its config was outdated, so I tried updating it like so:

```nix
  services.kubernetes = {
    roles = [ "master" "node" ];
    masterAddress = "localhost";
  };
  networking.bridges = {
    cbr0.interfaces = [];
  };
  networking.interfaces = {
    cbr0.ipv4.addresses = [ {
      address = "192.168.86.64";
      prefixLength = 24;
    } ];
  };
  virtualisation.docker.enable = true;
  virtualisation.docker.extraOptions = "--iptables=false --ip-masq=false -b cbr0";
```

Unfortunately, this did not fix docker (in fact, it broke my normal internet connection until I rolled back)

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.78, NixOS, 19.03.173582.df7e351af91 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(james): `""`
 - channels(root): `"nixos-19.03.173582.df7e351af91"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71040
