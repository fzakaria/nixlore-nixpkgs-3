From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: fix tests on some machines
Date: Tue, 07 May 2019 17:04:15 +0000
Message-ID: <61059.c490165644@nixpkgs.nixlore.dev>
In-Reply-To: <61059@nixpkgs.nixlore.dev>
References: <61059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61059#issuecomment-490165644
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or you may tell Nix to use no more than 8 cores to build
```nim
  preBuild = ''
    export NIX_BUILD_CORES=$(( $NIX_BUILD_CORES<=8 ? $NIX_BUILD_CORES:8 ))
  '';
```
