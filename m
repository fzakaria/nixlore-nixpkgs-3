From: "jolmg" <jolmg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get nokogiri, a rails dependency, to build with bundlerEnv
Date: Fri, 16 Sep 2016 20:45:41 +0000
Message-ID: <18401.c247704873@nixpkgs.nixlore.dev>
In-Reply-To: <18401@nixpkgs.nixlore.dev>
References: <18401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18401#issuecomment-247704873
X-GitHub-Login: jolmg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured I can debug the gem package by using nix-shell with this default.nix:
``` nix
with import <nixpkgs> {};

let simpleGem =
      { version
      , gemName
      , gemPath ? []
      , sha256
      } @ args:
      buildRubyGem (args // {
        inherit ruby rubygems;
        type = "gem";
        remotes = ["https://rubygems.org"];
      });
in

simpleGem {
  gemName = "nokogiri";
  sha256 = "17pjhvm4yigriizxbbpx266nnh6nckdm33m3j4ws9dcg99daz91p";
  version = "1.6.8";
  gemPath = [
    (simpleGem {
      sha256 = "0lljiqnm0b4z6iy87lzapwrdfa6ps63x2z5zbs038iig8dqx2g0z";
      version = "1.1.7";
      gemName = "pkg-config";
    })
    (simpleGem {
      sha256 = "1y25adxb1hgg1wb2rn20g3vl07qziq6fz364jc5694611zz863hb";
      version = "2.1.0";
      gemName = "mini_portile2";
    })
  ];
}
```
but running `unpackPhase` in the shell gives me this error:
```
unpacking source archive /nix/store/y8wf8kjaqqkkdbcwra3y5027kxi4bw4b-nokogiri-1.6.8.gem
do not know how to unpack source archive /nix/store/y8wf8kjaqqkkdbcwra3y5027kxi4bw4b-nokogiri-1.6.8.gem
exit
```
I ran `typeset -f unpackPhase` and got back what looks like the generic unpacker. Why didn't I get [this](https://github.com/NixOS/nixpkgs/blob/release-16.03/pkgs/development/interpreters/ruby/build-ruby-gem/default.nix#L100)? I thought maybe it was wrapping over it, but they both run the `preUnpack` and `postUnpack` hooks.
