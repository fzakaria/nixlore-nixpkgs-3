From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modified `findInputs` breaks backward compatibility
Date: Sun, 27 Aug 2017 18:26:23 +0000
Message-ID: <28600.c325215614@nixpkgs.nixlore.dev>
In-Reply-To: <28600@nixpkgs.nixlore.dev>
References: <28600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28600#issuecomment-325215614
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
let
    installPhase = ''
      mkdir $out
      propagated=""
      for i in $propagatedBuildInputs; do
        echo PROP-OUT-FOR-$name
        echo $i
        findInputs $i propagated propagated-build-inputs
      done
      echo PROPAGATED
      echo ''${propagated[@]}
    '';
```
