From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: 2019.3.46 -> 2019.4.1
Date: Thu, 28 Nov 2019 11:19:11 +0000
Message-ID: <73974.r324207212@nixpkgs.nixlore.dev>
In-Reply-To: <73974@nixpkgs.nixlore.dev>
References: <73974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73974#pullrequestreview-324207212
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://logs.nix.ci/?key=nixos/nixpkgs.73974&attempt_id=dd019a46-5ed0-4b3d-aa0c-dfdd958a4a3d

You are missing some dependencies:
* `imagemagick` in `nativeBuildInputs` (for `convert` at build time)
* It complains about various libraries, apparently, you are supposed to set paths to Qt directly: https://github.com/CoatiSoftware/Sourcetrail#for-unix

[`linux_package.cmake`](https://github.com/CoatiSoftware/Sourcetrail/blob/6041f997a91779dc126b66ba4e037492f65b7df4/cmake/linux_package.cmake) just proves my point about no one understanding CMake. Build manager simply is not meant for installing dependencies. They should use [`find_package`](https://cmake.org/cmake/help/v3.16/command/find_package.html) for Qt and let it find all its dependencies as well.

`NIX_LDFLAGS = [ "-lrt" ];` might help for the undefined `shm_open` if [this](https://stackoverflow.com/questions/9923495/undefined-reference-shm-open-already-add-lrt-flag-here) is correct. Or apply this patch https://github.com/CoatiSoftware/Sourcetrail/pull/784
