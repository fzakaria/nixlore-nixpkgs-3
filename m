From: "masaeedu" <masaeedu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4v: explicitly depend on openssl 1.0 series
Date: Thu, 24 Oct 2019 22:38:26 +0000
Message-ID: <71301.c546130482@nixpkgs.nixlore.dev>
In-Reply-To: <71301@nixpkgs.nixlore.dev>
References: <71301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71301#issuecomment-546130482
X-GitHub-Login: masaeedu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to make sure I'm not bungling the configuration stuff, I tried running `nix show-derivation nixpkgs.p4v` and it looks like the stuff did end up in the ld path:

```
{
  "/nix/store/b8nhy124ic2c09a0916pc06v1i2iny1v-p4v-2017.3.1601999.drv": {
    ...
    "env": {
      ...
      "ldLibraryPath": "/nix/store/pjx3f50x0qziyivs7rbg5s12p99nn2np-gcc-7.4.0-lib/lib:/nix/store/zxmcidggfwy1zl6j4nsxh2anvmvdp4jc-qtbase-5.12.0/lib:/nix/store/b5m3vb3kafp42zk3lyp7rmvivwl2aa5g-qtmultimedia-5.12.0/lib:/nix/store/7m7zzralcpchxivl20wfcmsbwkpgfnff-qtscript-5.12.0/lib:/nix/store/97dsa15flz5ssl7gnkqiif469kmr1zbm-qtsensors-5.12.0/lib:/nix/store/wl72lkrlaxzwkxr4wc9hq7a52cqg50id-qtwebkit-5.212-alpha-01-26-2018/lib:/nix/store/1g9n3mxrawawa5p9mv8g2baaxjvdg2ag-openssl-1.0.2s/lib",
      "name": "p4v-2017.3.1601999",
      "nativeBuildInputs": "/nix/store/1nhp2lgbj7bdrw3qb2f81dwmh476pd9f-hook",
      "out": "/nix/store/f4xlr9k61zkrhz331937c17kzl09p9bf-p4v-2017.3.1601999",
      ...
    }
  }
}
```

Specifically the last thing in `ldLibraryPath` is `/nix/store/1g9n3mxrawawa5p9mv8g2baaxjvdg2ag-openssl-1.0.2s/lib`. Which seems right-ish.
