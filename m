From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: unable to build k3s
Date: Sat, 11 Apr 2020 17:09:53 +0000
Message-ID: <85010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85010
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When attempting to add the k3s package, it fails to build.

**To Reproduce**
Steps to reproduce the behavior:
1. add `pkgs.k3s` to `environment.systemPackages`
2. run `nixos-rebuild switch`

**Expected behavior**
`k3s` should build and be available in the system.

**Additional context**
Relevant build output:
```
# nixos-rebuild switch
...
copying path ...
...
building '/nix/store/0hcyj55rrkym2fqiin25wr86gihxawwb-k3s-build-1.drv'...
unpacking sources
unpacking source archive /nix/store/h9l4nphzq7jxyyjdbz58nid493631zq9-k3s
source root is k3s
patching sources
applying patch /nix/store/01wlfk4nsaslcj3j63y9bk1wqrvk8h0d-00-k3s.patch
patching file main.go
patching file scripts/build
patching file scripts/package-cli
configuring
building
/build/go/src/github.com/rancher/k3s /build
patching script interpreter paths in ./scripts/build ./scripts/version.sh
./scripts/build: interpreter directive changed from "/bin/bash" to "/nix/store/ffli6m23501dkiznwlkf6n4xvrj02snr-bash-4.4-p23/bin/bash"
./scripts/version.sh: interpreter directive changed from "/bin/bash" to "/nix/store/ffli6m23501dkiznwlkf6n4xvrj02snr-bash-4.4-p23/bin/bash"
++ dirname ./scripts/build
+ cd ./scripts/..
+ . ./scripts/version.sh
++ TREE_STATE=clean
+++ git status --porcelain --untracked-files=no
./scripts/version.sh: line 4: git: command not found
++ '[' -n '' ']'
+++ git log -n3 '--pretty=format:%H %ae'
+++ grep -v ' drone@localhost$'
+++ cut -f1 '-d '
./scripts/version.sh: line 9: git: command not found
+++ head -1
++ COMMIT=
++ '[' -z '' ']'
+++ git rev-parse HEAD
./scripts/version.sh: line 11: git: command not found
++ COMMIT=
build failed in buildPhase with exit code 127
To attach install cntr and run the following command as root:

   cntr attach -t command cntr-/nix/store/aah1gghirm35591lgpj6nnviqp2xs9iy-k3s-build-1
```


**Metadata**
```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/qr6dpv0wl37p00rdj5pijn1mkz0wfkwd-bash-interactive-4.4-p23-dev
copying path '/nix/store/qr6dpv0wl37p00rdj5pijn1mkz0wfkwd-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.15, NixOS, 20.09pre220429.9b0d2f3fd15 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(ngerstle): `"home-manager"`
 - channels(root): `"nixos-20.09pre220429.9b0d2f3fd15, nixos-20.03-20.03beta1155.29eddfc36d7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:  nixpkgs.k3s (k3s)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85010
