From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkl: init at 2019.0.117
Date: Thu, 27 Sep 2018 14:46:18 +0000
Message-ID: <47182.c425120807@nixpkgs.nixlore.dev>
In-Reply-To: <47182@nixpkgs.nixlore.dev>
References: <47182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47182#issuecomment-425120807
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build this expression on Darwin with the following changes:


```
  src = fetchurl {
    url = "http://registrationcenter-download.intel.com/akdlm/irc_nas/tec/13565/m_mkl_${version}.dmg";
    sha256 = "1f1jppac7vqwn00hkws0p4njx38ajh0n25bsjyb5d7jcacwfvm02";
  };
```

```
  buildPhase = ''for f in Contents/Resources/pkg/*.tgz; do tar xzvf $f; done'' ;
```


```
 installPhase = ''
     mkdir -p $out/lib
     cp -r compilers_and_libraries_${version}/mac/mkl/include $out/
     cp -r compilers_and_libraries_${version}/mac/mkl/lib/* $out/lib/
     cp -r compilers_and_libraries_${version}/licensing/mkl/en/license.txt $out/lib/
  '';
```

`undmg` also needs to be added to the `buildInputs`.

Perhaps the package could be modified to support both Linux and Darwin?  I'm not familiar enough with `nix` expressions to do it myself, unfortunately.
