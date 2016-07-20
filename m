From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.10.0 -> 0.11.0
Date: Wed, 20 Jul 2016 14:33:53 +0000
Message-ID: <17124.c233967788@nixpkgs.nixlore.dev>
In-Reply-To: <17124@nixpkgs.nixlore.dev>
References: <17124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17124#issuecomment-233967788
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That didn't take long to patch, unfortunately it doesn't seem to build with Chroot enabled due to networking being disabled.

---

Reviewed 1 of 1 files at r1.
Review status: all files reviewed at latest revision, 1 unresolved discussion, some commit checks broke.

---

_[pkgs/os-specific/linux/sysdig/default.nix, line 27 [r1]](https://reviewable.io:443/reviews/nixos/nixpkgs/17124#-KN7iL1eSNjj9acLFmNG:-KN7iL1eSNjj9acLFmNH:1577229231) ([raw file](https://github.com/nixos/nixpkgs/blob/794b93992d9eee08f6859a6f981478ae06832324/pkgs/os-specific/linux/sysdig/default.nix#L27)):_

> ``` Nix
>   cmakeFlags = [
>     "-DUSE_BUNDLED_DEPS=OFF"
>     "-DUSE_BUNDLED_JQ=ON"
> ```
With this enabled, it seems to try and download fromthe internet during the build, which isn't allowed:
```
Scanning dependencies of target jq
[  1%] Creating directories for 'jq'
[  2%] Performing download step (download, verify and extract) for 'jq'
-- downloading...
     src='http://download.draios.com/dependencies/jq-1.5.tar.gz'
     dst='/tmp/nix-build-sysdig-0.11.0.drv-0/sysdig-0.11.0/build/jq-prefix/src/jq-1.5.tar.gz'
     timeout='none'
CMake Error at jq-stamp/download-jq.cmake:27 (message):
  error: downloading 'http://download.draios.com/dependencies/jq-1.5.tar.gz'
  failed

    status_code: 6
    status_string: "Couldn't resolve host name"
    log: getaddrinfo(3) failed for download.draios.com:80

  Couldn't resolve host 'download.draios.com'

  Closing connection 0
```
---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/17124#-:-KN7hyzOzHRczuZZnfPI:546775244)_
