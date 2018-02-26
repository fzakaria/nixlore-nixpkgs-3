From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 0.9.3 -> 1.0.6
Date: Mon, 26 Feb 2018 12:35:03 +0000
Message-ID: <35602.c368486246@nixpkgs.nixlore.dev>
In-Reply-To: <35602@nixpkgs.nixlore.dev>
References: <35602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35602#issuecomment-368486246
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following packages depending on Consul have to be checked for compatibility with Consul 1.0:

Let's wait a week for the projects persons pinged here to respond before we go ahead with the upgrade.

* [x] [`vault`](https://github.com/NixOS/nixpkgs/blob/fc232422201c0364dbd57826c9a137cc1239caea/nixos/modules/services/security/vault.nix) (which I assume works with latest consul given that it's also by HashiCorp) (CC @volth)
* [x] [`envconsul`](https://github.com/NixOS/nixpkgs/blob/fc232422201c0364dbd57826c9a137cc1239caea/pkgs/tools/system/envconsul/default.nix), also by HashiCorp so it probably works (CC @ryantm @pradeepchhetri)
* [ ] [`confd`](https://github.com/NixOS/nixpkgs/blob/fc232422201c0364dbd57826c9a137cc1239caea/nixos/modules/services/misc/confd.nix) (CC @wkennington @bachp @kamilchm @offlinehacker @fpletz @jagajaga)
* [ ] [`terraform` providers](https://github.com/NixOS/nixpkgs/blob/fc232422201c0364dbd57826c9a137cc1239caea/pkgs/applications/networking/cluster/terraform/providers/data.nix) (CC @zimbatm @mbode @Fuuzetsu @adisbladis)
* [x] `haskellPackages.consul-haskell` (I [filed a question](https://github.com/alphaHeavy/consul-haskell/issues/19))
  * @nh2 maintains this now (https://github.com/alphaHeavy/consul-haskell/issues/23), and the [new release v0.5.0](https://hackage.haskell.org/package/consul-haskell-0.5.0) is compatible with up to and including Consul 1.6.
* [ ] `haskellPackages.wai-middleware-consul` (I pinged the maintainers to ask if it works OK with Consul 1.0)
* [X] [`consul-alerts`](https://github.com/NixOS/nixpkgs/blob/fc232422201c0364dbd57826c9a137cc1239caea/pkgs/servers/monitoring/consul-alerts/default.nix) (I [filed a question](https://github.com/AcalephStorage/consul-alerts/issues/226)) (CC @kamilchm); they ~will [test it](https://github.com/AcalephStorage/consul-alerts/issues/226#issuecomment-368993367) within a week or so~ have confirmed it's compatible with 1.0.6 using a newly added test suite
* [X] [`prometheus-consul-exporter`](https://github.com/NixOS/nixpkgs/blob/fc232422201c0364dbd57826c9a137cc1239caea/pkgs/servers/monitoring/prometheus/consul-exporter.nix) (I [filed a question](https://github.com/prometheus/consul_exporter/issues/75, a [user said it's working fine with >= 1.0](https://github.com/prometheus/consul_exporter/issues/75#issuecomment-379286996)) (CC @hectorj)
* [ ] [`pythonPackages.consul`](https://github.com/NixOS/nixpkgs/blob/fc232422201c0364dbd57826c9a137cc1239caea/pkgs/top-level/python-packages.nix#L2628-L2647) (CC @desiderius @FRidh @martijnvermaat @mimadrid) (upstream PR https://github.com/cablehead/python-consul/pull/182 merged, need to upgrade it in nixpkgs)

Also

* [ ] Do what I wrote in https://github.com/NixOS/nixpkgs/pull/41239#issuecomment-393000879 to explain how to actually update `consul-ui`'s Ruby dependencies
