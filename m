From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: init at 1.0.8
Date: Thu, 04 Jul 2019 03:46:48 +0000
Message-ID: <64276.c508327409@nixpkgs.nixlore.dev>
In-Reply-To: <64276@nixpkgs.nixlore.dev>
References: <64276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64276#issuecomment-508327409
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what `nix-review` is doing I'm afraid, but the `.dev` output does indeed work:

```
[a@link:/etc/nixos/nixpkgs]$ nix-build -A mimalloc.dev
/nix/store/cakp59n2if4c86a19dmxqi0j67xzjj7c-mimalloc-1.0pre104_1125271-dev

[a@link:/etc/nixos/nixpkgs]$ find result-dev/
result-dev/
result-dev/share
result-dev/share/cmake
result-dev/share/cmake/mimalloc-config.cmake
result-dev/share/cmake/mimalloc-config-version.cmake
result-dev/share/cmake/mimalloc.cmake
result-dev/share/cmake/mimalloc-release.cmake
result-dev/include
result-dev/include/mimalloc.h
result-dev/nix-support
result-dev/nix-support/propagated-build-inputs
```
