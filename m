From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.14.2.1 -> 4.15.1
Date: Fri, 08 Nov 2019 16:39:31 +0000
Message-ID: <72956.r314321059@nixpkgs.nixlore.dev>
In-Reply-To: <72956@nixpkgs.nixlore.dev>
References: <72956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72956#pullrequestreview-314321059
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nix-review pr 72956` [1](https://github.com/Mic92/nix-review)

  1 package are marked as broken and were skipped:
- osquery (python37Packages.rpm)

  6 package failed to build:
- lattice-diamond (python37Packages.rpm)
  - oracleXE (python37Packages.rpm)
  - plex (python37Packages.rpm)
  - plexRaw (python37Packages.rpm)
  - python27Packages.koji (python37Packages.rpm)
  - python27Packages.rpm (python37Packages.rpm)

  43 package were build:
- aliza (python37Packages.rpm)
  - arrayfire (python37Packages.rpm)
  - aucdtect (python37Packages.rpm)
  - bluejeans-gui (python37Packages.rpm)
  - clair (python37Packages.rpm)
  - clickshare-csc1 (python37Packages.rpm)
  - createrepo_c (python37Packages.rpm)
  - dell-530cdn (python37Packages.rpm)
  - diffoscope (python37Packages.rpm)
  - doodle (python37Packages.rpm)
  - drawio (python37Packages.rpm)
  - dsseries (python37Packages.rpm)
  - dtrx (python37Packages.rpm)
  - ec2-utils (python37Packages.rpm)
  - epkowa (python37Packages.rpm)
  - epm (python37Packages.rpm)
  - epson-201106w (python37Packages.rpm)
  - epson-workforce-635-nx625-series (python37Packages.rpm)
  - epson_201207w (python37Packages.rpm)
  - flatpak-builder (python37Packages.rpm)
  - forge (python37Packages.rpm)
  - gnunet (python37Packages.rpm)
  - gnunet_git (python37Packages.rpm)
  - gutenprintBin (python37Packages.rpm)
  - hpmyroom (python37Packages.rpm)
  - hydra (python37Packages.rpm)
  - intel-ocl (python37Packages.rpm)
  - libextractor (python37Packages.rpm)
  - libsolv (python37Packages.rpm)
  - megacli (python37Packages.rpm)
  - mkl (python37Packages.rpm)
  - postscript-lexmark (python37Packages.rpm)
  - python27Packages.mkl-service (python37Packages.rpm)
  - python27Packages.rhpl (python37Packages.rpm)
  - python37Packages.mkl-service (python37Packages.rpm)
  - rpm (python37Packages.rpm)
  - python38Packages.mkl-service (python37Packages.rpm)
  - python38Packages.rpm (python37Packages.rpm)
  - rpm-ostree (python37Packages.rpm)
  - rpmextract (python37Packages.rpm)
  - vdrPlugins.xineliboutput (python37Packages.rpm)
  - vk-messenger (python37Packages.rpm)
  - yandex-disk (python37Packages.rpm)

---

* `lattice-diamond` and `oracleXE` failed only because I don't have the sources prefetched in my store
* `plex` and `plexRaw` because unfree
* `python27Packages.rpm` and `python27Packages.koji` are new failures

Logs from python27Packages.rpm are explicit:
```console
checking whether python3 version is >= 2.7... no
configure: error: Python interpreter is too old
```
-> it's now Py3 only
