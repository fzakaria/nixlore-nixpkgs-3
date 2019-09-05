From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Thu, 05 Sep 2019 11:25:39 +0000
Message-ID: <68135.c528319360@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#issuecomment-528319360
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvolosatovs I did a `nox-review` on my branch and found the following failures:
```
 /nix/store/0xaddkf0ma3h0mlny3273icn2g3ixzgk-lnd-0.7.1-beta.drv
  /nix/store/137jp3qyvllfy08z6pvnsxlr6f0w37zg-magnetico-0.8.1.drv
  /nix/store/w16anbv6bcjsfi2jmq3qsf8l4shki2rh-qtwebkit-5.212-alpha-01-26-2018.drv
  /nix/store/ll4nzrllg4hijlpyysp2zx3639607s78-phantomjs-2.1.1.drv
  /nix/store/2dnvggx9qzmbdq147nf8vfy59akd2rk4-grafana-6.3.5.drv
  /nix/store/39xbs03k9qpbxlz4p6g332q69j2r182w-grpcui-0.2.0.drv
  /nix/store/5550hrgpg9xaf7rxz5wx07f5s6rdxpdf-conftest-0.7.0.drv
  /nix/store/5ip41wik25fxsbrha7y54v2h4h6x69c5-vault-1.2.2-go-modules.drv
  /nix/store/6bgchfqk6wh94w7g698kiyiy44r12zdk-lazydocker-0.7.drv
  /nix/store/6d3xh04ma6vykabwphfx26hgfqf4hzim-cue-0.0.3.drv
  /nix/store/6qa5yf2bw16zs0dyjrq35b0fv5jb8l8m-helmfile-0.79.3.drv
  /nix/store/8g4bjj61lz3xy6y2kyhwhi1mmd9xrxsc-bazel-watcher-0.10.3.drv
  /nix/store/8m67bqhh8z4qh71xqf7y2knc84k0dfpc-ctop-0.7.2.drv
  /nix/store/vqyw3sl6al0346kvq7zdhd1p6xxcgv3q-terraform-provider-elasticsearch-0.7.0.drv
  /nix/store/zwqh87wy5aa8xz9x100928qzibw14s7p-tf-plugin-env.drv
  /nix/store/v1zb0437a90y72fmlv3jz8klsf9yxj30-terraform-0.11.14.drv
  /nix/store/bhl5ik1dva2ad2bjvjrqfriyf7dnhfiv-terragrunt-0.17.4.drv
  /nix/store/cnpl55ripjq788bzafn6d76kkh426adq-ghq-0.12.6.drv
  /nix/store/hgga50qy7qmji6ifqp9qwxv82q3wy84q-terraform-lsp-0.0.5.drv
  /nix/store/hmvq28ga6agsignci3mdm9nhvjbnbkwh-prometheus_varnish_exporter-1.5.1.drv
  /nix/store/inkjfbyzkhcb51z4xf5i82k93a2hrh8f-scaleway-cli-1.17.drv
  /nix/store/k2z4p92p9vma8i0d589ws1qx4qvkqpa5-gotestsum-0.3.5.drv
  /nix/store/khfagkcdkygmsjj782zp6s6iw17jw228-curlie-1.2.0.drv
  /nix/store/kngxad53xhiy0cbf2y8aap6y86hdjxr4-prow-unstable-2019-08-14.drv
  /nix/store/lp1a7y4byli5l4zgdsnfbp52npd1np4c-packr-2.5.2.drv
  /nix/store/mhykzrg6r4x2alv8rppngzkqcwxaw417-tendermint-0.32.2.drv
  /nix/store/mq3w6khxlrqpx4yqg4697bz754qla9jg-restic-0.9.5.drv
  /nix/store/ng8f7mizfqpmqzb4phx3qmlvf3zrnq0q-cri-o-1.15.0.drv
  /nix/store/q54c9h6smxg2sxka6ib9qdx4zjddx9fg-openshift-origin-3.11.0.drv
  /nix/store/q57x1sg297v01dw7mk51kmq7ylqmn0ri-wtf-0.21.0.drv
  /nix/store/s4mlrqhdd26f8429chwxhsby652nk76x-git-lfs-2.7.2.drv
  /nix/store/sjmc0hllxzpa6lhalac6wp1y8zfs2l2q-vault-1.2.2.drv
  /nix/store/spf0xv7l7pf18r1ayv2rdngal29c6vrn-cockroach-19.1.1.drv
  /nix/store/x54vx64xkcfrlg46yqp0h82nw8xqq6jc-consul-1.6.0.drv
  /nix/store/x5pfsam5chjzrnx38969sxfpiar4522l-ipfs-0.4.21.drv
  /nix/store/xl2iyn7cznni9ri5zq65v2ydsd9lcfwp-blockbook-0.3.1.drv
  /nix/store/y9bcmy7ycwvr3wnqmdv68fnawv5d4bd5-deepin-wm-1.9.38.drv
  /nix/store/ydbmnf9372y75pa2r94zdmvwq3z99pl8-minishift-1.34.0.drv
  /nix/store/z8jw1w8i61ibggxbj6c772jd6r04s2gz-skydive-0.17.0.drv
  /nix/store/zjv7saninzagsnw6g41jqjg7w95gcys9-eksctl-0.4.3.drv
```
