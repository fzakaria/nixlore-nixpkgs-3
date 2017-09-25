From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.buildImage` fails
Date: Mon, 25 Sep 2017 13:59:05 +0000
Message-ID: <29636.c331889747@nixpkgs.nixlore.dev>
In-Reply-To: <29636@nixpkgs.nixlore.dev>
References: <29636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29636#issuecomment-331889747
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, i think i found the issue.  by looking into `pkgs/build-support/fetchurl/builder.sh` i found that they use `--insecure` flag for `curl`.  This is okay because we check sha256 hash anyway.  So to get pullImage to work we can simply specify `--src-tls-verify=false` when calling `skopeo copy ...`.  I tried on my machine and got it working.

excerpt form my pkgs/build-support/docker/default.nix
```
  pullImage =
    let
      nameReplace = name: builtins.replaceStrings ["/" ":"] ["-" "-"] name;
    in
      # For simplicity we only support sha256.
      { imageName, imageTag ? "latest", imageId ? "${imageName}:${imageTag}"
      , sha256, name ? (nameReplace "docker-image-${imageName}-${imageTag}.tar") }:
      runCommand name {
        impureEnvVars=pkgs.stdenv.lib.fetchers.proxyImpureEnvVars;
        outputHashMode="flat";
        outputHashAlgo="sha256";
        outputHash=sha256;
      }
      ''
        ${pkgs.skopeo}/bin/skopeo copy \
            docker://${imageId} \
            docker-archive://$out:${imageId} \
            --src-tls-verify=false
      '';
```
