From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Wed, 15 May 2019 19:38:18 +0000
Message-ID: <60423.c492794981@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#issuecomment-492794981
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 'the "name to pname" change will need to be split off before we can see that'' -> does it change the derivation?

Yes, in a minor way:
```
# cat test.nix
with import <nixpkgs> {};

{
  name = stdenv.mkDerivation rec {
    name = "test-${version}";
    version = "1.0";
  };
  pname = stdenv.mkDerivation {
    pname = "test";
    version = "1.0";
  };
}
# nix-instantiate test.nix
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/6vjcwl20a12nwbxlzfjd6rxk15m0iynw-test-1.0.drv
/nix/store/rwr296152lpmyr3f7glldk5xyqa1pgqj-test-1.0.drv
```
Easy to see that this is an effect of adding additional `pname` attribute to the call of `derivation`
```
# diff <(nix show-derivation /nix/store/6vjcwl20a12nwbxlzfjd6rxk15m0iynw-test-1.0.drv) \
       <(nix show-derivation /nix/store/rwr296152lpmyr3f7glldk5xyqa1pgqj-test-1.0.drv)
2c2
<   "/nix/store/6vjcwl20a12nwbxlzfjd6rxk15m0iynw-test-1.0.drv": {
---
>   "/nix/store/rwr296152lpmyr3f7glldk5xyqa1pgqj-test-1.0.drv": {
5c5
<         "path": "/nix/store/vvbjxpf3ajnc4p3vdbwl3qiav9sixyax-test-1.0"
---
>         "path": "/nix/store/fhim0c4222m3vi3znqcyf57h6ixc6n8g-test-1.0"
46c46
<       "out": "/nix/store/vvbjxpf3ajnc4p3vdbwl3qiav9sixyax-test-1.0",
---
>       "out": "/nix/store/fhim0c4222m3vi3znqcyf57h6ixc6n8g-test-1.0",
48a49
>       "pname": "test",
```
I guess we just run similar diff on `vscode` derivation before and after your PR and see if anything other than added `pname` is changed.
