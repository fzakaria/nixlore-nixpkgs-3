From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dockerTools.pullImage` fails to pull image when behind corporate proxy
Date: Tue, 12 Sep 2017 12:42:52 +0000
Message-ID: <29271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29271
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Git repository with problem to reproduce is [here](https://github.com/kuznero/monitor/blob/36ff55e85bd649b5ae0992ebd50636489e11a7c9/docker.nix).
`nix-build docker.nix` fails to `dockerTools.pullImage` and gives the following error:

```
WARN[0013] Error getting v2 registry: Get https://registry-1.docker.io/v2/: proxyconnect tcp: dial tcp 127.0.0.1:3128: getsockopt: connection refused
INFO[0013] Attempting next endpoint for pull after error: Get https://registry-1.docker.io/v2/: proxyconnect tcp: dial tcp 127.0.0.1:3128: getsockopt: connection refused
ERRO[0013] Handler for POST /v1.30/images/create returned error: Get https://registry-1.docker.io/v2/: proxyconnect tcp: dial tcp 127.0.0.1:3128: getsockopt: connection refused
Error response from daemon: Get https://registry-1.docker.io/v2/: proxyconnect tcp: dial tcp 127.0.0.1:3128: getsockopt: connection refused
[   29.472194] reboot: Power down
builder for ‘/nix/store/1yzv58ac9cdrc28ic81fj4d34g5v9jjx-docker-image-alpine-3.3.tar.drv’ failed with exit code 1
```

## Technical details

My developer OS setup is behind corporate proxy (I am using Cntlm for that), thus occurencies of `127.0.0.1:3128`.

I have recently switched to channel 17.09.

Might be related to recent change done to [pull.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/pull.nix).

* System: 17.09beta484.64a563f15b (Hummingbird)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.09beta484.64a563f15b"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29271
