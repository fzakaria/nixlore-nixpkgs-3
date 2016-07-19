From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newrelic-sysmond: 1.5.1 -> 2.3.0
Date: Tue, 19 Jul 2016 02:02:26 +0000
Message-ID: <17077.c233510718@nixpkgs.nixlore.dev>
In-Reply-To: <17077@nixpkgs.nixlore.dev>
References: <17077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17077#issuecomment-233510718
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally, it works and runs. I predictably get a failure because I don't have a license:
```
$ ./result/bin/nrsysmond -f -d verbosedebug -l /dev/stdout
2016-07-18 20:59:20.048 (7603) verbose: Executing './result/bin/nrsysmond'
2016-07-18 20:59:20.048 (7603) info: Docker: using connection url='http://localhost'
2016-07-18 20:59:20.048 (7603) info: Docker: connecting over socket='/var/run/docker.sock'
2016-07-18 20:59:20.048 (7603) verbosedebug: nr_cfg_collector() = 'collector.newrelic.com'
2016-07-18 20:59:20.048 (7603) verbosedebug: nr_cfg_logfile() = '/dev/stdout'
2016-07-18 20:59:20.048 (7603) verbosedebug: nr_cfg_loglevel() = 'verbosedebug'
2016-07-18 20:59:20.048 (7603) verbosedebug: nr_cfg_pidfile() = '/tmp/nrsysmond.pid'
2016-07-18 20:59:20.048 (7603) verbosedebug: nr_cfg_ssl_cafile() = '<NULL>'
2016-07-18 20:59:20.048 (7603) verbosedebug: nr_cfg_ssl_capath() = '<NULL>'
2016-07-18 20:59:20.048 (7603) verbosedebug: nr_cfg_proxy() = '<NULL>'
2016-07-18 20:59:20.048 (7603) verbosedebug: nr_cfg_auditlog() = '<NULL>'
2016-07-18 20:59:20.048 (7603) verbosedebug: nr_cfg_hostname() = '<NULL>'
2016-07-18 20:59:20.048 (7603) verbosedebug: nr_cfg_labels() = '(NULL)'
2016-07-18 20:59:20.048 (7603) verbosedebug: nr_cfg_disable_nfs() = 0
2016-07-18 20:59:20.048 (7603) verbosedebug: nr_cfg_docker_connection() = '/var/run/docker.sock'
2016-07-18 20:59:20.049 (7603) verbosedebug: nr_cfg_docker_cert_path() = '/home/grahamc/.docker'
2016-07-18 20:59:20.049 (7603) verbosedebug: nr_cfg_docker_cert() = '<NULL>'
2016-07-18 20:59:20.049 (7603) verbosedebug: nr_cfg_docker_key() = '<NULL>'
2016-07-18 20:59:20.049 (7603) verbosedebug: nr_cfg_docker_cacert() = '<NULL>'
2016-07-18 20:59:20.049 (7603) verbosedebug: nr_cfg_disable_docker() = 0
2016-07-18 20:59:20.049 (7603) verbosedebug: nr_cfg_cgroup_root() = '/sys/fs/cgroup'
2016-07-18 20:59:20.049 (7603) verbosedebug: nr_cfg_host_root() = '(null)'
2016-07-18 20:59:20.049 (7603) verbosedebug: extra: {'Infrastructure', 0, 0, '<NULL>', 0, 1, 0, 0x0, 0}
2016-07-18 20:59:20.049 (7603) error: invalid or missing license key - cannot proceed. Please edit your configuration file and provide a valid New Relic license key. The server monitor can not start up without one.
```
I think this is good to merge, but if you would please update the `version` to use a variable, that would be a bonus.

---

Review status: 0 of 1 files reviewed at latest revision, 1 unresolved discussion, some commit checks failed.

---

_[pkgs/servers/monitoring/newrelic-sysmond/default.nix, line 10 [r2]](https://reviewable.io:443/reviews/nixos/nixpkgs/17077#-KN-sNltBTGbLTvTkT_Q:-KN-sNltBTGbLTvTkT_R:1909917075) ([raw file](https://github.com/nixos/nixpkgs/blob/be1a5e16252204c93b4fa6d124b0b7240e321707/pkgs/servers/monitoring/newrelic-sysmond/default.nix#L10)):_

> ``` Nix
>   src = fetchurl {
>     url = "http://download.newrelic.com/server_monitor/archive/2.3.0.132/newrelic-sysmond-2.3.0.132-linux.tar.gz";
>     sha256 = "0cdvffdsadfahfn1779zjfawz6l77awab3g9mw43vsba1568jh4f";
> ```
I think it would be preferable to embed the version string as a separate variable, and reference it, like: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/continuous-integration/jenkins/default.nix#L3-L8 (note the `rec` keyword.)

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/17077#-:-KN-slzv1EfeuH5UkSSk:-1643019759)_
