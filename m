From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkl: incorrect install_name on Darwin
Date: Tue, 19 Mar 2019 21:46:59 +0000
Message-ID: <57697.c474597456@nixpkgs.nixlore.dev>
In-Reply-To: <57697@nixpkgs.nixlore.dev>
References: <57697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57697#issuecomment-474597456
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the install_name is `@rpath/libmkl_rt.dylib`. I was able to fix it with the following `postInstallPhase` in the mkl package:

```
  postInstallPhase = if setdenv.isDarwin then ''
      for f in $out/lib/*.dylib; do
          install_name_tool -id $out/lib/`basename $f` $f
      done
  '';
```

CC @bhipple
