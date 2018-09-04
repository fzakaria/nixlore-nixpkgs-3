From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build pytorch
Date: Tue, 04 Sep 2018 18:01:39 +0000
Message-ID: <46032.c418462753@nixpkgs.nixlore.dev>
In-Reply-To: <46032@nixpkgs.nixlore.dev>
References: <46032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46032#issuecomment-418462753
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp
I was unaware of #45773 and independently tried bumping package version and stumbled upon RPATH issue too. I manually checked the binary and found there is a entry referring to build directory. I guess authors tried to reference library in the same dir and in addition to $ORIGIN added explicit absolute directory.
In my case I ended with this hack:
```
preFixup = ''
    function join_by { local IFS="$1"; shift; echo "$*"; }
    function strip2 {
      echo "FILE" $1
      echo OLD_RPATH
      patchelf --print-rpath $1
      IFS=':'
      read -ra RP <<< `patchelf --print-rpath $1`
      RP_NEW=`join_by : ''${RP[@]:2}`
      patchelf --set-rpath \$ORIGIN:''${RP_NEW} $1
      echo NEW_RPATH
      echo $RP_NEW
      echo ACTUAL_RP
      patchelf --print-rpath $1
    }

    for f in `find ''${out} -name 'libcaffe2*.so'`
    do
      strip2 $f
    done
  '';
```
Also during local build I see test script failure during downloading some testing tensors. Is it some kind of nix build isolation mechanism in action?
