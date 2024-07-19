From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable IPv6 for docker by configuration
Date: Fri, 19 Jul 2024 15:24:13 +0000
Message-ID: <68349.c2239453903@nixpkgs.nixlore.dev>
In-Reply-To: <68349@nixpkgs.nixlore.dev>
References: <68349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68349#issuecomment-2239453903
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks Bob!

This is great!

Nix config example
```
  virtualisation.docker.enable = true;
  virtualisation.docker.daemon.settings = {
    data-root = "/home/das/docker/";
    userland-proxy = false;
    experimental = true;
    ipv6 = true;
    fixed-cidr-v6 = "fd00::/80";
    metrics-addr = "0.0.0.0:9323";
    log-driver = "json-file";
    log-opts.max-size = "10m";
    log-opts.max-file = "10";
  };
```

Becomes
```
[das@t14:~/nixos/t14]$ ps ax |grep dockerd
1039704 ?        Ssl    0:00 /nix/store/gffv48mh99irwv4rk097jq98hj9kiv21-moby-24.0.9/libexec/docker/dockerd --config-file=/nix/store/c4dlljhmyy11lfgj8zsr8gka2c1dljlz-daemon.json
1040215 pts/7    S+     0:00 grep dockerd

[das@t14:~/nixos/t14]$ cat /nix/store/c4dlljhmyy11lfgj8zsr8gka2c1dljlz-daemon.json
{
  "data-root": "/home/das/docker/",
  "experimental": true,
  "fixed-cidr-v6": "fd00::/80",
  "group": "docker",
  "hosts": [
    "fd://"
  ],
  "ipv6": true,
  "live-restore": true,
  "log-driver": "json-file",
  "log-opts": {
    "max-file": "10",
    "max-size": "10m"
  },
  "metrics-addr": "0.0.0.0:9323",
  "userland-proxy": false
}
```

I'm probably not actually going to log like this, because the default logging to journald is more suitable, but for some projects json logging might be useful.
