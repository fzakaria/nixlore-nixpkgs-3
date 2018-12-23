From: "dgarzon" <dgarzon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImageWithNixDb fails due to wrong permissions
Date: Sun, 23 Dec 2018 00:50:12 +0000
Message-ID: <52713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52713
X-GitHub-Login: dgarzon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When building a Docker image with `dockerTools.buildImageWithNixDb` it fails with the following error:
```
Generating the nix database...
Warning: only the database of the deepest Nix layer is loaded.
         If you want to use nix commands in the container, it would
         be better to only have one layer that contains a nix store.
error: creating directory '/tmp/nix-build-docker-layer-my-image.drv-0/layer/nix/store': Permission denied
```

### Steps to reproduce
```
dockerTools.buildImageWithNixDb {
  name     = project.name;
  tag      = project.version;
  created  = "now";
  contents = [
    bash
    binutils
    bootstrap
    cacert
    coreutils
    direnv
    docker
    findutils
    gnugrep
    gnused
    nix
    openssh
    rsyslog
    shadow
    tree
    utillinux
    which
  ] ++ cache;

  config = {
    Cmd     = [ "${bash}/bin/bash" "-c" "${bootstrap}/bin/bootstrap" ];
    Volumes = {
      "/var/lib/docker" = {};
    };
  };
}
```
Where `cache` is a list of derivation paths (~150). If I remove the `++ cache` the image builds as expected, so I am struggling to understand why concatenating a list of paths will result in the aforementioned error.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.93-linuxkit-aufs`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.2`
 - nixpkgs: `/nix/store/ml2yq4cj4n234bp7srawm674b93sak4i-nixpkgs-unstable-2018-09-21`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52713
