From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kubernetes: Patch kube-proxy for iptables 1.6.2 compatibility
Date: Thu, 15 Mar 2018 23:03:47 +0000
Message-ID: <36739.c373550358@nixpkgs.nixlore.dev>
In-Reply-To: <36739@nixpkgs.nixlore.dev>
References: <36739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36739#issuecomment-373550358
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests won't run on Hydra, just like they don't run on OfBorg.

I need to publish logs as to _why_ they don't evaluate obviously, but if you try them like I showed you'll see why:

```
[nix-shell:~/projects/nixpkgs]$ HOME=/homeless-shelter NIX_PATH=nixpkgs=$(pwd) nix-instantiate ./nixos/release.nix -A tests.kubernetes.dns.singlenode --option restrict-eval true --option build-timeout 1800 --arg supportedSystems  '["x86_64-linux"]' --show-trace
error: while evaluating the attribute 'singlenode' at /home/grahamc/projects/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/grahamc/projects/nixpkgs/nixos/release.nix:30:25, called from /home/grahamc/projects/nixpkgs/lib/attrsets.nix:199:52:
while evaluating 'hydraJob' at /home/grahamc/projects/nixpkgs/lib/customisation.nix:162:14, called from /home/grahamc/projects/nixpkgs/nixos/release.nix:30:28:
while evaluating the attribute 'outPath' at /home/grahamc/projects/nixpkgs/lib/customisation.nix:178:13:
while evaluating the attribute 'outPath' at /home/grahamc/projects/nixpkgs/lib/customisation.nix:147:13:
while evaluating the attribute 'buildCommand' of the derivation 'vm-test-run-kubernetes-dns-singlenode' at /home/grahamc/projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'buildCommand' of the derivation 'nixos-test-driver-kubernetes-dns-singlenode' at /home/grahamc/projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'buildCommand' of the derivation 'nixos-vm' at /home/grahamc/projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'system.build.toplevel' at /home/grahamc/projects/nixpkgs/nixos/modules/system/activation/top-level.nix:263:5:
while evaluating 'foldr' at /home/grahamc/projects/nixpkgs/lib/lists.nix:34:20, called from /home/grahamc/projects/nixpkgs/nixos/modules/system/activation/top-level.nix:134:12:
while evaluating 'fold'' at /home/grahamc/projects/nixpkgs/lib/lists.nix:37:15, called from /home/grahamc/projects/nixpkgs/lib/lists.nix:41:8:
while evaluating 'showWarnings' at /home/grahamc/projects/nixpkgs/nixos/modules/system/activation/top-level.nix:100:18, called from /home/grahamc/projects/nixpkgs/nixos/modules/system/activation/top-level.nix:107:16:
while evaluating 'foldr' at /home/grahamc/projects/nixpkgs/lib/lists.nix:34:20, called from /home/grahamc/projects/nixpkgs/nixos/modules/system/activation/top-level.nix:100:23:
while evaluating 'fold'' at /home/grahamc/projects/nixpkgs/lib/lists.nix:37:15, called from /home/grahamc/projects/nixpkgs/lib/lists.nix:41:8:
while evaluating the attribute 'warnings' at /home/grahamc/projects/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/grahamc/projects/nixpkgs/lib/modules.nix:75:45, called from /home/grahamc/projects/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute 'value' at /home/grahamc/projects/nixpkgs/lib/modules.nix:312:9:
while evaluating the option `warnings':
while evaluating the attribute 'isDefined' at /home/grahamc/projects/nixpkgs/lib/modules.nix:344:5:
while evaluating 'filterOverrides' at /home/grahamc/projects/nixpkgs/lib/modules.nix:419:21, called from /home/grahamc/projects/nixpkgs/lib/modules.nix:328:18:
while evaluating 'concatMap' at /home/grahamc/projects/nixpkgs/lib/lists.nix:102:18, called from /home/grahamc/projects/nixpkgs/lib/modules.nix:425:8:
while evaluating 'concatMap' at /home/grahamc/projects/nixpkgs/lib/lists.nix:102:18, called from /home/grahamc/projects/nixpkgs/lib/modules.nix:323:17:
while evaluating anonymous function at /home/grahamc/projects/nixpkgs/lib/modules.nix:323:28, called from undefined position:
while evaluating 'dischargeProperties' at /home/grahamc/projects/nixpkgs/lib/modules.nix:386:25, called from /home/grahamc/projects/nixpkgs/lib/modules.nix:324:62:
while evaluating the attribute 'value' at /home/grahamc/projects/nixpkgs/lib/modules.nix:216:48:
while evaluating the attribute 'config.warnings' at /home/grahamc/projects/nixpkgs/nixos/modules/system/boot/systemd.nix:702:5:
while evaluating anonymous function at /home/grahamc/projects/nixpkgs/lib/attrsets.nix:224:10, called from undefined position:
while evaluating anonymous function at /home/grahamc/projects/nixpkgs/nixos/modules/system/boot/systemd.nix:702:51, called from /home/grahamc/projects/nixpkgs/lib/attrsets.nix:224:16:
while evaluating 'optional' at /home/grahamc/projects/nixpkgs/lib/lists.nix:198:20, called from /home/grahamc/projects/nixpkgs/nixos/modules/system/boot/systemd.nix:703:7:
while evaluating the attribute 'serviceConfig.Type' at /home/grahamc/projects/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/grahamc/projects/nixpkgs/lib/modules.nix:75:45, called from /home/grahamc/projects/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute 'value' at /home/grahamc/projects/nixpkgs/lib/modules.nix:312:9:
while evaluating the option `systemd.services.kube-apiserver.serviceConfig':
while evaluating the attribute 'mergedValue' at /home/grahamc/projects/nixpkgs/lib/modules.nix:339:5:
while evaluating anonymous function at /home/grahamc/projects/nixpkgs/lib/modules.nix:339:32, called from /home/grahamc/projects/nixpkgs/lib/modules.nix:339:19:
while evaluating 'merge' at /home/grahamc/projects/nixpkgs/lib/types.nix:267:20, called from /home/grahamc/projects/nixpkgs/lib/modules.nix:342:8:
while evaluating 'mapAttrs' at /home/grahamc/projects/nixpkgs/lib/attrsets.nix:198:17, called from /home/grahamc/projects/nixpkgs/lib/types.nix:268:9:
while evaluating 'filterAttrs' at /home/grahamc/projects/nixpkgs/lib/attrsets.nix:115:23, called from /home/grahamc/projects/nixpkgs/lib/types.nix:268:35:
while evaluating 'concatMap' at /home/grahamc/projects/nixpkgs/lib/lists.nix:102:18, called from /home/grahamc/projects/nixpkgs/lib/attrsets.nix:116:18:
while evaluating anonymous function at /home/grahamc/projects/nixpkgs/lib/attrsets.nix:116:29, called from undefined position:
while evaluating anonymous function at /home/grahamc/projects/nixpkgs/lib/types.nix:268:51, called from /home/grahamc/projects/nixpkgs/lib/attrsets.nix:116:62:
while evaluating the attribute 'ExecStart' at /home/grahamc/projects/nixpkgs/lib/attrsets.nix:334:7:
while evaluating anonymous function at /home/grahamc/projects/nixpkgs/lib/types.nix:268:86, called from /home/grahamc/projects/nixpkgs/lib/attrsets.nix:334:15:
while evaluating the attribute 'optionalValue' at /home/grahamc/projects/nixpkgs/lib/modules.nix:346:5:
while evaluating 'filterOverrides' at /home/grahamc/projects/nixpkgs/lib/modules.nix:419:21, called from /home/grahamc/projects/nixpkgs/lib/modules.nix:328:18:
while evaluating 'concatMap' at /home/grahamc/projects/nixpkgs/lib/lists.nix:102:18, called from /home/grahamc/projects/nixpkgs/lib/modules.nix:425:8:
while evaluating 'concatMap' at /home/grahamc/projects/nixpkgs/lib/lists.nix:102:18, called from /home/grahamc/projects/nixpkgs/lib/modules.nix:323:17:
while evaluating anonymous function at /home/grahamc/projects/nixpkgs/lib/modules.nix:323:28, called from undefined position:
while evaluating 'dischargeProperties' at /home/grahamc/projects/nixpkgs/lib/modules.nix:386:25, called from /home/grahamc/projects/nixpkgs/lib/modules.nix:324:62:
while evaluating the attribute 'value' at /home/grahamc/projects/nixpkgs/lib/types.nix:273:55:
while evaluating the attribute 'ExecStart' at /home/grahamc/projects/nixpkgs/nixos/modules/services/cluster/kubernetes/default.nix:861:11:
while evaluating 'optionalString' at /home/grahamc/projects/nixpkgs/lib/strings.nix:138:26, called from /home/grahamc/projects/nixpkgs/nixos/modules/services/cluster/kubernetes/default.nix:863:15:
while evaluating the attribute 'etcd.caFile' at /home/grahamc/projects/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/grahamc/projects/nixpkgs/lib/modules.nix:75:45, called from /home/grahamc/projects/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute 'value' at /home/grahamc/projects/nixpkgs/lib/modules.nix:312:9:
while evaluating the option `services.kubernetes.etcd.caFile':
while evaluating the attribute 'isDefined' at /home/grahamc/projects/nixpkgs/lib/modules.nix:344:5:
while evaluating anonymous function at /home/grahamc/projects/nixpkgs/lib/modules.nix:333:19, called from /home/grahamc/projects/nixpkgs/lib/modules.nix:333:14:
while evaluating the attribute 'value._type' at /home/grahamc/projects/nixpkgs/lib/modules.nix:424:73:
while evaluating the attribute 'value.content' at /home/grahamc/projects/nixpkgs/lib/modules.nix:482:14:
while evaluating the attribute 'default' at /home/grahamc/projects/nixpkgs/nixos/modules/services/cluster/kubernetes/default.nix:178:9:
while evaluating the attribute 'caFile' at /home/grahamc/projects/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/grahamc/projects/nixpkgs/lib/modules.nix:75:45, called from /home/grahamc/projects/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute 'value' at /home/grahamc/projects/nixpkgs/lib/modules.nix:312:9:
while evaluating the option `services.kubernetes.caFile':
while evaluating the attribute 'isDefined' at /home/grahamc/projects/nixpkgs/lib/modules.nix:344:5:
while evaluating 'filterOverrides' at /home/grahamc/projects/nixpkgs/lib/modules.nix:419:21, called from /home/grahamc/projects/nixpkgs/lib/modules.nix:328:18:
while evaluating 'concatMap' at /home/grahamc/projects/nixpkgs/lib/lists.nix:102:18, called from /home/grahamc/projects/nixpkgs/lib/modules.nix:425:8:
while evaluating 'concatMap' at /home/grahamc/projects/nixpkgs/lib/lists.nix:102:18, called from /home/grahamc/projects/nixpkgs/lib/modules.nix:323:17:
while evaluating anonymous function at /home/grahamc/projects/nixpkgs/lib/modules.nix:323:28, called from undefined position:
while evaluating 'dischargeProperties' at /home/grahamc/projects/nixpkgs/lib/modules.nix:386:25, called from /home/grahamc/projects/nixpkgs/lib/modules.nix:324:62:
while evaluating the attribute 'value' at /home/grahamc/projects/nixpkgs/lib/modules.nix:216:48:
while evaluating the attribute 'config.caFile' at /home/grahamc/projects/nixpkgs/nixos/tests/kubernetes/kubernetes-common.nix:11:5:
while evaluating the attribute 'passAsFile' of the derivation 'master-keys' at /home/grahamc/projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the derivation attribute 'name' at /home/grahamc/projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating 'noKey' at /home/grahamc/projects/nixpkgs/nixos/tests/kubernetes/certs.nix:26:11, called from /home/grahamc/projects/nixpkgs/nixos/tests/kubernetes/certs.nix:165:20:
while evaluating 'filterAttrs' at /home/grahamc/projects/nixpkgs/lib/attrsets.nix:115:23, called from /home/grahamc/projects/nixpkgs/nixos/tests/kubernetes/certs.nix:26:20:
while evaluating 'concatMap' at /home/grahamc/projects/nixpkgs/lib/lists.nix:102:18, called from /home/grahamc/projects/nixpkgs/lib/attrsets.nix:116:18:
while evaluating 'createSigningCertKey' at /home/grahamc/projects/nixpkgs/nixos/tests/kubernetes/certs.nix:52:26, called from /home/grahamc/projects/nixpkgs/nixos/tests/kubernetes/certs.nix:90:8:
while evaluating 'noCSR' at /home/grahamc/projects/nixpkgs/nixos/tests/kubernetes/certs.nix:25:11, called from /home/grahamc/projects/nixpkgs/nixos/tests/kubernetes/certs.nix:53:6:
while evaluating 'filterAttrs' at /home/grahamc/projects/nixpkgs/lib/attrsets.nix:115:23, called from /home/grahamc/projects/nixpkgs/nixos/tests/kubernetes/certs.nix:25:20:
while evaluating 'concatMap' at /home/grahamc/projects/nixpkgs/lib/lists.nix:102:18, called from /home/grahamc/projects/nixpkgs/lib/attrsets.nix:116:18:
while evaluating 'runWithCFSSL' at /home/grahamc/projects/nixpkgs/nixos/tests/kubernetes/certs.nix:9:24, called from /home/grahamc/projects/nixpkgs/nixos/tests/kubernetes/certs.nix:53:13:
access to path '/nix/store/xyi4nppbpshcfrgx4vlc827l3bz5qgfk-ca-cfss.json' is forbidden in restricted mode
```

In other words, the test seems to be using IFD which is not permitted.
