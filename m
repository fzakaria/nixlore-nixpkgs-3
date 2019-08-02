From: "johnchildren" <johnchildren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override idris-no-deps in idrisPackages for builtin packages
Date: Fri, 02 Aug 2019 13:09:19 +0000
Message-ID: <64807.c517694342@nixpkgs.nixlore.dev>
In-Reply-To: <64807@nixpkgs.nixlore.dev>
References: <64807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64807#issuecomment-517694342
X-GitHub-Login: johnchildren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thought I might be able to solve this issue by specifying overrides as well. But no luck

```
{ fetchFromGitHub, haskell, haskellPackages, idrisPackages }:
let
  idrisLatestSrc = fetchFromGitHub {
    owner = "idris-lang";
    repo = "Idris-dev";
    rev = "v1.3.2";
    sha256 = "0yh61jz0xkrihrss7svcwzyqwkv11bn625zj8fp65pdi6p6mdmbk";
  };

  idrisLatest = let
    haskellPackagesOverriden = haskellPackages.override {
      overrides = self: super: {
        idris = haskell.lib.dontCheck (self.callCabal2nix "idris" idrisLatestSrc {});
      };
  }; in haskellPackagesOverriden.idris;

  idrisPackagesOverriden = idrisPackages.override {
    idris-no-deps = idrisLatest;
    overrides = self: super: {
      idris = super.idris.override { idris-no-deps = idrisLatest; };
    };
  };

in with idrisPackagesOverriden; idrisPackagesOverriden.with-packages [ prelude base ]
```

This is what the derivation for base looks like

```
cat /nix/store/2jw4br4732i20jnlmgyjdi05wda1v9cn-idris-base-1.3.2.drv
Derive([("out","/nix/store/6ifzyi6rmhcv60lfasf833fj1f9b2drg-idris-base-1.3.2","","")],[("/nix/store/0miw3wq8aiyqxvniwic07dmx096x1gyj-source.drv",["out"]),("/nix/store/5nihn1a7pa8b25l9zafqaqibznlvvp3f-bash-4.4-p23.drv",["out"]),("/nix/store/dp0vki0zsr72rgf2vx4bfvbz3smi4sd0-idris-prelude-1.3.2.drv",["out"]),("/nix/store/lxjjmkkj70lq7vfxkcgwgv5xdzx8vfp5-idris-1.3.1.drv",["out"]),("/nix/store/sczc97zc8npshs34vv34l70cgvf7ggv3-gmp-6.1.2.drv",["dev"]),("/nix/store/v3hy3fmw3iyn54ia8gbkmiaaw7rwk4w0-stdenv-linux.drv",["out"])],["/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"],"x86_64-linux","/nix/store/xfghy8ixrhz3kyy6p724iv3cxji088dx-bash-4.4-p23/bin/bash",["-e","/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"],[("buildInputs","/nix/store/9jpyp2jwqmjarspwkk15vhiyi067zl68-idris-1.3.1 /nix/store/7r1zz6b943wrakfdqsxr465qbr35wc59-gmp-6.1.2-dev"),("buildPhase","runHook preBuild\nidris --build base.ipkg\nrunHook postBuild\n"),("builder","/nix/store/xfghy8ixrhz3kyy6p724iv3cxji088dx-bash-4.4-p23/bin/bash"),("checkPhase","runHook preCheck\nif grep -q tests base.ipkg; then\n  idris --testpkg base.ipkg\nfi\nrunHook postCheck\n"),("configureFlags",""),("depsBuildBuild",""),("depsBuildBuildPropagated",""),("depsBuildTarget",""),("depsBuildTargetPropagated",""),("depsHostHost",""),("depsHostHostPropagated",""),("depsTargetTarget",""),("depsTargetTargetPropagated",""),("doCheck",""),("doInstallCheck",""),("installPhase","runHook preInstall\n\nidris --install base.ipkg --ibcsubdir $out/libs\n\nIDRIS_DOC_PATH=$out/doc idris --installdoc base.ipkg || true\n\n# If the ipkg file defines an executable, install that\nexecutable=$(grep -Po '^executable = \\K.*' base.ipkg || true)\n# $executable intentionally not quoted because it must be quoted correctly\n# in the ipkg file already\nif [ ! -z \"$executable\" ] && [ -f $executable ]; then\n  mkdir -p $out/bin\n  mv $executable $out/bin/$executable\nfi\n\nrunHook postInstall\n"),("name","idris-base-1.3.2"),("nativeBuildInputs",""),("out","/nix/store/6ifzyi6rmhcv60lfasf833fj1f9b2drg-idris-base-1.3.2"),("outputs","out"),("patches",""),("postPatch","runHook prePatch\nsed -i base.ipkg -e \"/^opts/ s|-i \\\\.\\\\./|-i /nix/store/9jpyp2jwqmjarspwkk15vhiyi067zl68-idris-1.3.1/libs/|g\"\n"),("postUnpack","sourceRoot=$sourceRoot/libs/base\n"),("propagatedBuildInputs","/nix/store/akrdhbhbhjdbwnr7cnbm1yh88clji0id-idris-prelude-1.3.2"),("propagatedNativeBuildInputs",""),("src","/nix/store/kw27sf82y62cm0d0m0fnlz6qw64dyrmq-source"),("stdenv","/nix/store/z31z45vbgirlw8zkkwih3qcf5zwazaw1-stdenv-linux"),("strictDeps",""),("system","x86_64-linux")])
```

Specifically:

```
("buildInputs","/nix/store/9jpyp2jwqmjarspwkk15vhiyi067zl68-idris-1.3.1 /nix/store/7r1zz6b943wrakfdqsxr465qbr35wc59-gmp-6.1.2-dev")
```

Which contains the wrong version of Idris.
