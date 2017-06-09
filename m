From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apparmor aa-complain
Date: Fri, 09 Jun 2017 23:01:07 +0000
Message-ID: <26463.c307518886@nixpkgs.nixlore.dev>
In-Reply-To: <26463@nixpkgs.nixlore.dev>
References: <26463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26463#issuecomment-307518886
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add packages or profiles like the `lxc` module does:

```
security.apparmor.packages = [ pkgs.lxc ];
security.apparmor.profiles = [ "${pkgs.lxc}/etc/apparmor.d/lxc-containers" ];
```

By default some profiles are already loaded (in my case it also includes lxc).

```
$ sudo systemctl cat apparmor
# /nix/store/ya3gpbvlrq1hyff03n92qyj4x5rwk8b8-unit-apparmor.service/apparmor.service
[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/fmp6hi6x306s61npw24i97ksb037v8nc-glibc-locales-2.25/lib/locale/locale-archive"
Environment="PATH=/nix/store/v64g1yg79b4i3cc7ajxzi5gik4sq2737-coreutils-8.27/bin:/nix/store/pzniwigry771hvqqlr939jmddcqh79m6-findutils-4.6.0/bin:/nix/store/96kg25hm8m95l3lsh88cm379a883i7jp-gnugrep-3.0/bin:/nix/store/fv7a8li0j9fs3nbfifhfqlr54i5vx5rz-gnused-4.4/bin:/nix/store/f346cnnkfxy4sc27q5aa9al8is4mnzqk-systemd-232/bin:/nix/store/v64g1yg79b4i3cc7ajxzi5gik4sq2737-coreutils-8.27/sbin:/nix/store/pzniwigry771hvqqlr939jmddcqh79m6-findutils-4.6.0/sbin:/nix/store/96kg25hm8m95l3lsh88cm379a883i7jp-gnugrep-3.0/sbin:/nix/store/fv7a8li0j9fs3nbfifhfqlr54i5vx5rz-gnused-4.4/sbin:/nix/store/f346cnnkfxy4sc27q5aa9al8is4mnzqk-systemd-232/sbin"
Environment="TZDIR=/nix/store/c67wrah64bf33cgs7d1iqc4kaj8ryawa-tzdata-2016j/share/zoneinfo"



ExecStart=/nix/store/hs4yd1ncqppd2rsi6dm08xnss10ch6ig-apparmor-parser-2.10/bin/apparmor_parser -rKv  -I /nix/store/4agfz7b0kd4davn70ii4ql0w9l0nccxa-apparmor-profiles-2.10/etc/apparmor.d -I /nix/store/2s56lnf6k6fwj2y381n99qdb1rrnycyw-lxc-2.0.7/etc/apparmor.d "/nix/store/2s56lnf6k6fwj2y381n99qdb1rrnycyw-lxc-2.0.7/etc/apparmor.d/lxc-containers"
ExecStart=/nix/store/hs4yd1ncqppd2rsi6dm08xnss10ch6ig-apparmor-parser-2.10/bin/apparmor_parser -rKv  -I /nix/store/4agfz7b0kd4davn70ii4ql0w9l0nccxa-apparmor-profiles-2.10/etc/apparmor.d -I /nix/store/2s56lnf6k6fwj2y381n99qdb1rrnycyw-lxc-2.0.7/etc/apparmor.d "/nix/store/jgr9yrjrrzza8j8r6qbzrg8iyc3wrhb2-ping"
ExecStop=/nix/store/hs4yd1ncqppd2rsi6dm08xnss10ch6ig-apparmor-parser-2.10/bin/apparmor_parser -Rv "/nix/store/2s56lnf6k6fwj2y381n99qdb1rrnycyw-lxc-2.0.7/etc/apparmor.d/lxc-containers"
ExecStop=/nix/store/hs4yd1ncqppd2rsi6dm08xnss10ch6ig-apparmor-parser-2.10/bin/apparmor_parser -Rv "/nix/store/jgr9yrjrrzza8j8r6qbzrg8iyc3wrhb2-ping"
RemainAfterExit=yes
Type=oneshot


```
