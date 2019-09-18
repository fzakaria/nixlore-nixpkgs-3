From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Wed, 18 Sep 2019 00:04:24 +0000
Message-ID: <68135.c532453809@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#issuecomment-532453809
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running a local nix-review pr 68135 and seeing the following failures (will update as it finds more failures).

/nix/store/c4arazdqach2nama5q2vzi15pbmc03vv-conftest-0.12.0.drv
/nix/store/mkbjg872j3bb7vvmcx3hia7nzvs4hh0a-cockroach-19.1.4.drv
/nix/store/wsbdvnslhsz76hzg6zclmy9i17x6k599-documize-community-3.3.0.drv
/nix/store/snfapr84y8rcl9wqila7z3l12k7qp3b9-grafana-6.3.5.drv
/nix/store/nlnfcwp7wj2lxv5m5jvss3p0am9s4cjk-kubernetes-1.15.3.drv
/nix/store/jp8iw70y2xzgb24vmk96iq40h75003pb-magnetico-0.8.1.drv
/nix/store/f39fwyhxd8dxfd2ls97i4anal0d617as-openshift-origin-3.11.0.drv
/nix/store/gcr8sk6ii3v91gklv7wlz1k87xpyql7s-packetbeat-6.8.3.drv
/nix/store/z3gz7yr10nyh612xcrclljhk78bwqp8b-prometheus_varnish_exporter-1.5.1.drv
/nix/store/b07q34s6p404mnsy622m3vyb5b9jr518-prometheus-2.12.0.drv
/nix/store/86hk8sz6naycf9zjf4fxvl05hkcpgq36-vault-1.2.3.drv
/nix/store/c5w0ccyky8r2yhsfs97ppwhlcnyf448m-wal-g-0.2.0.drv
[failure.txt](https://github.com/NixOS/nixpkgs/files/3624150/failure.txt)

There are fixes at 
https://github.com/NixOS/nixpkgs/compare/master...c00w:go1_13

For contest and cockroach I just downgraded them. For documize-community I switched it to go modules.

grafana needs its xerrors version upgraded - for now I downgraded it.

Kubernetes needs a downgrade (1.16 is only going to support go 1.12.9 and isn't released yet). Forcing the go binary to 1.12

I believe the issue with magnetico is that it doesn't have a go.sum file and is thus trying to hit the golang sum db. For now I downgraded it.

Openshift has a more complicated build system - downgraded it to 1.12

Packetbeat has a dependency which triggers an error about cgo conflicts in 1.13. I didn't create a fix.

Vault had a changed module hash with go1.13, updated it's hash - also errors with subdirectory api not being in main module. It's doing something complicated with multiple modules in one repo + excluding packages doesn't work well.
