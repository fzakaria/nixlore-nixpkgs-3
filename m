From: "stianlagstad" <stianlagstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dstask: init at 0.18
Date: Sun, 24 May 2020 09:23:09 +0000
Message-ID: <87383.c633203307@nixpkgs.nixlore.dev>
In-Reply-To: <87383@nixpkgs.nixlore.dev>
References: <87383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87383#issuecomment-633203307
X-GitHub-Login: stianlagstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that [these](https://github.com/NixOS/nixpkgs/pull/87383/checks?check_run_id=702688100) [two](https://github.com/NixOS/nixpkgs/pull/87383/checks?check_run_id=702688091) checks fail with:

> vendor folder exists, please set 'vendorSha256=null;' or 'deleteVendor=true;' in your expression

That's from [this part of the nix expression](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-modules/generic/default.nix#L87):
```
    buildPhase = args.modBuildPhase or ''
      runHook preBuild
      if [ ${deleteFlag} == "true" ]; then
        rm -rf vendor
      fi
      if [ -e vendor ]; then
        echo "vendor folder exists, please set 'vendorSha256=null;' or 'deleteVendor=true;' in your expression"
        exit 10
      fi
      go mod vendor
      mkdir -p vendor
      runHook postBuild
    '';
```

I don't understand enough of this yet to know what to do. @naggie are you able to assist?
