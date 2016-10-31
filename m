From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools introduced breaking changes?
Date: Mon, 31 Oct 2016 11:32:40 +0000
Message-ID: <20016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20016
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a setup for creating a layered docker image which used to work just fine. Trying to build this on master fails:

```nix
{ stdenv
, dockerTools
, nodejs
, nodeModules
, imageName
, tagName
, app
}:

let

  dependOnNodeModules = import ./buildRuntimeDep.nix {
    inherit stdenv;
    pkg = nodeModules;
    name = "node_modules_prod";
  };

  dependOnNodejs = import ./buildRuntimeDep.nix {
    inherit stdenv;
    pkg = nodejs;
    name = "nodejs";
  };

  nodejsImage = dockerTools.buildImage {
    name = imageName + "-nodejs";
    tag = tagName;
    fromImage = null;
    contents = [ dependOnNodejs ];
  };

  nodeModulesImage = dockerTools.buildImage {
    name = imageName + "-modules";
    tag = tagName;
    fromImage = nodejsImage;
    contents = [ dependOnNodeModules ];
  };

in
  dockerTools.buildImage {
    fromImage = nodeModulesImage;

    name = imageName;
    tag = tagName;

    runAsRoot = ''
      #!${stdenv.shell}
      ${dockerTools.shadowSetup}
      groupadd -r app
      useradd -r -g app -d / -M app
    '';

    config = {
      Env = [ "BABEL_DISABLE_CACHE=1" "NODE_ENV=production" ];
      Cmd = [ "${nodejs}/bin/node" "${app}/index.js" ];
      WorkingDir = "${app}";
      ExposedPorts = {
        "3000/tcp" = {};
      };
    };
  }
```

This is called with:
```
imageName = docker-registry.hc.ag/hc/hc-web:nodejs-testing.932ff5fcf472763d7d4738ecdde95b699f1b7ff4`
tagName = nodejs-testing.932ff5fcf472763d7d4738ecdde95b699f1b7ff4
```

And results in:

```
error: while evaluating the attribute ‘fromImage’ of the derivation ‘docker-image-hc-web.tar.gz’ at /nix/store/giv1wvnk2xmdl6rbh94hhxwmplwqv9kc-8839f0356fb913447364c7160778995db8583ba2/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute ‘fromImage’ of the derivation ‘docker-image-hc-web-modules.tar.gz’ at /nix/store/giv1wvnk2xmdl6rbh94hhxwmplwqv9kc-8839f0356fb913447364c7160778995db8583ba2/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute ‘buildCommand’ of the derivation ‘docker-image-hc-web-nodejs.tar.gz’ at /nix/store/giv1wvnk2xmdl6rbh94hhxwmplwqv9kc-8839f0356fb913447364c7160778995db8583ba2/pkgs/build-support/trivial-builders.nix:7:14:
invalid character ‘/’ in name ‘docker-layer-docker-registry.hc.ag/hc/hc-web-nodejs’
```

I am also confused by the fact that layers are prefixed with `docker-layer-` now. This way it cannot be pushed to the repository since the name is not correct anymore

----

I *think* this is caused by one of the recent changes to dockerTools by @adnelson - can you have a look at this? I need to find the time to git bisect this.

*UPDATE*: I did bisect this and as expected it fails starting with  d5316884e4177f8d77366886eeffc2d66f599358

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20016
