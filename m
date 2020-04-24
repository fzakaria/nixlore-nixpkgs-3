From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost170: Fix cmake files
Date: Fri, 24 Apr 2020 07:46:24 +0000
Message-ID: <73940.c618859434@nixpkgs.nixlore.dev>
In-Reply-To: <73940@nixpkgs.nixlore.dev>
References: <73940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73940#issuecomment-618859434
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, what's the status of this?

I also experience the issue described in https://github.com/NixOS/nixpkgs/issues/63104 with this error message in a build:

```
make[2]: *** No rule to make target '/nix/store/rxqaqc7j9a7fpwj0gspn5wiwxq1pybqz-boost-1.72.0-dev/lib/libboost_iostreams.so.1.72.0', needed by 'libmatrix_client.so.0.3.0'.  Stop.
```

Just to note anyone who may want to perform the version bump I'm attempting:

I'm trying to build [`mtxclient` 0.3.0](https://github.com/Nheko-Reborn/mtxclient/releases/tag/v0.3.0) which depends on `boost17x` and `mtxclient` is a dependency of [nheko 0.7.1](https://github.com/Nheko-Reborn/nheko/releases/tag/v0.7.1) (matrix client).
