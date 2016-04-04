From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild dry-run` should sort by package name, not path
Date: Mon, 04 Apr 2016 08:33:10 +0000
Message-ID: <14324.c205194630@nixpkgs.nixlore.dev>
In-Reply-To: <14324@nixpkgs.nixlore.dev>
References: <14324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14324#issuecomment-205194630
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sorting is done by nix, so it's a different repo anyway. It's not at all clear to me what should be the "correct" ordering. At least for derivations built (not fetched) there certainly seems that the topological order is considered (maybe incomparables are tie-broken by something else):

```
these derivations will be built:
  /nix/store/hb6cvphnxkmf1lvixskg3fzl81vxaxag-test-framework-hunit-0.3.0.2.drv
  /nix/store/mzqxycss22nscqdwycg7x85hrbr2llf6-test-framework-quickcheck2-0.3.0.3.drv
  /nix/store/10vhigl2as0haa4s9bazn6h0wyz5zndx-base64-bytestring-1.0.0.1.drv
  /nix/store/6mwpdqnlf8x0rc4xqk4lbi76nvijzag0-pem-0.2.2.drv
  /nix/store/3j8rqfzfch3fbrxqy0sj93aqnvs6g7y1-pcre-light-0.4.0.4.drv
  /nix/store/gnxjljzij9a1wyn0g7v0d3df1p34zqgz-tagged-0.8.3.drv
  /nix/store/vwr3rznn6vqdvcvl4irlca34hcap5gfh-stm-2.4.4.1.drv
  /nix/store/b8f5qng4fm22wjgwv47gynvslq5prjad-async-2.1.0.drv
  /nix/store/hiz0z8m20qmidwzg8g49vifxqlshwcbh-transformers-compat-0.4.0.4.drv
  /nix/store/c8b63sil43iqciffr1kvmpl11pm9pyj5-optparse-applicative-0.12.1.0.drv
  /nix/store/gw2ixci1gysfcdfxr2baazly68jlj30l-regex-tdfa-rc-1.1.8.3.drv
  /nix/store/iap4zg6gfnd53apj4vpcl52w801qgvgv-unbounded-delays-0.1.0.9.drv
  /nix/store/nj3mbpsmr9jg0hdxmdmbnsvzy9flcxci-clock-0.6.0.1.drv
  /nix/store/rkw7in265rrwwrmjpf2lmip259n3ikrx-tasty-0.11.0.2.drv
  /nix/store/r9h48kvhx9lvwvymgpg79mrqvznn3pi6-tasty-hunit-0.9.2.drv
  /nix/store/ncx614k08svj1nqm60y1g8cisgrwah51-tasty-quickcheck-0.8.4.drv
  /nix/store/g6ds35gg0n9khkw451glskivljlhwvhw-hourglass-0.2.10.drv
  /nix/store/nn9whqqqbxzibr3mhz4s1lawsqcgssxk-memory-0.11.drv
  /nix/store/a3vr1yklmrfpvy6b15yvxpxljddcb7fl-asn1-types-0.3.2.drv
  /nix/store/hykc6iyrjaqi99zbh47yba7kj1qqbhcn-asn1-encoding-0.9.3.drv
  /nix/store/w1wnfa5nm34zf1vwq7d9qgh51hjm2fzf-cryptonite-0.13.drv
  /nix/store/chxcdbrwj3gdq5gx70bpzx7cdvy6n8zj-asn1-parse-0.9.4.drv
  /nix/store/y3pzm1isvv0q3hzh24kdd70fzvqlh79q-x509-1.6.3.drv
  /nix/store/2b4ha310lqciafd4r2pbdyknl9znhjrd-x509-store-1.6.1.drv
  /nix/store/ikgsy1g05pqmbkh01xg2dz5hpy0jagcz-transformers-base-0.4.4.drv
  /nix/store/z3vrggdij124x50zyn8lgjhmvfb1qakh-monad-control-1.0.0.5.drv
  /nix/store/4abkxg4giqfplb1sa1xpk68p5ms61ng0-lifted-base-0.2.3.6.drv
  /nix/store/n8glkdzh51h680wrkiknly5r6cv6a0nn-setenv-0.1.1.3.drv
  /nix/store/ykribbz5y0s2b08ix66s805z87s3dcaq-quickcheck-io-0.1.2.drv
  /nix/store/zmzdwd3lycr7cgfg3snrgqdg1wxa8vsb-hspec-expectations-0.7.2.drv
  /nix/store/sd8s7zcs5ywy029127w7a9f0wy9fjvcg-hspec-meta-2.2.1.drv
  /nix/store/arjgx90c108viq3z298pyx0g7amw3804-hspec-discover-2.2.2.drv
  /nix/store/7k8x9v0kmf1kd6ph9q723yqvaaqiybr2-exceptions-0.8.2.1.drv
  /nix/store/pxilnzywi05h15fxw1brg8qnn20ggfm9-temporary-1.2.0.4.drv
[...]
```
