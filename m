From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init mandoc at 1.13.4 & replace groff with it in libedit and bsdbuild
Date: Thu, 15 Sep 2016 17:43:06 +0000
Message-ID: <18619.c247398833@nixpkgs.nixlore.dev>
In-Reply-To: <18619@nixpkgs.nixlore.dev>
References: <18619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18619#issuecomment-247398833
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build doc
these derivations will be built:
  /nix/store/ychbizfy4yrynwb29rsn85v29l5s994r-libedit-20160903-3.1.drv
  /nix/store/9bb5kdkb1lmqnw8npnnah60g43f3m3xc-openssh-7.3p1.drv
  /nix/store/fjmczzyim7rzj1vdw9fi64rmgi02hccy-git-2.10.0.drv
  /nix/store/krbhw75czmnv13bhi15ihci9r4b7rbmd-fontforge-20160404.drv
  /nix/store/l3yykq6c9d3sgch55fgh5lc4wfkhnqws-dejavu-fonts-2.37.drv
  /nix/store/mlxwpkwr2a5s5infy0g9gjjw5ycgi0cf-fontconfig-2.11.1.drv
  /nix/store/vpac55q257fbcz5dvw5dvl8hsalmhwpp-openjdk-8u122b00.drv
  /nix/store/vrg5j32wl1in27hqjv1b59z1bbm8w031-jing-20091111.drv
  /nix/store/7f2jzkkibkvlx2yry0q8d7xjg8r38lhn-nixpkgs-manual.drv
these paths will be fetched (159.56 MiB download, 487.17 MiB unpacked):
  /nix/store/1dsibzm4inf83kgf55k7aylymq4b9vfh-openssh-7.3p1.tar.gz
.
.
.
```

@garbas This is above my pay grade... I'm taking out the libedit commit and letting this PR fly solo :)

For reference, all I did was to take out the deprecated wchar configure instruction ( See: http://thrysoee.dk/editline/ under Unicode ). Moreover, libedit shouldn't even affect cryptonite...

Well, that's someone else's problem now :dancer: 
Regarding the manual, now that I took out libedit and rebased on my system (16.09beta172.e3bdf6b (Flounder) - the 16.09 pre-release beta channel), _nix-build doc_ compiles fine.

So, I'm fairly certain all of this had nothing to do with this PR.

p.s. Both `nix-build nixos/release.nix --attr manual --show-trace` and `nix-build ./pkgs/top-level/release.nix --attr tarball --show-trace` work fine on 16.09beta172.e3bdf6b.
