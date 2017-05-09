From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Closure size: go applications depend on go compiler
Date: Tue, 09 May 2017 23:58:10 +0000
Message-ID: <21397.c300334719@nixpkgs.nixlore.dev>
In-Reply-To: <21397@nixpkgs.nixlore.dev>
References: <21397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21397#issuecomment-300334719
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following packages still reference go and probably shouldn't:

- go-ethereum
- fleet
- direnv
- storebrowse probably would if it built
- peco
- tmsu
- gotools
- godep
- prometheus
- prometheus-pushgateway
- prometheus-snmp-exporter
- prometheus-alertmanager
- cadvisor
- rkt
- docker-proxy
- acbuild
- arangodb
- md2man (attrpath go-md2man)
- hub (attrpath gitAndTools.hub)

This list may not be complete; I built it using `rg '\bgo\s*,'` (to find hopefully all the package functions that take go as an argument), building each of them, and checking if the result referenced go.

Shoutout to @joachifm for already fixing it for runc, docker, containerd, and kubernetes — thanks!
