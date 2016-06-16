From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 2016-01-06 -> 2016-06-09
Date: Thu, 16 Jun 2016 22:31:27 +0000
Message-ID: <16237.c226632893@nixpkgs.nixlore.dev>
In-Reply-To: <16237@nixpkgs.nixlore.dev>
References: <16237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16237#issuecomment-226632893
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm so I have this:

``` nix
  outputs = [ "dev" "out" "lib" ];

  installPhase = ''
    mkdir -p $dev $out $lib
    cp -r "release/"* $out
    rm -f $out/lib/${toRemove}
  '' ;
```

and my output paths look like this:

```
$ for output in out dev lib; do echo "$output: " $(ls $(nix-eval -n "\"\${pkgs.terra.$output}\"" | tr '"' ' ')); done
out:  bin lib share
dev:  include nix-support
lib: 
```

lib is empty, shouldn't it have moved it from $out?
