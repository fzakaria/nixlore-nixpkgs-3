From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: fix musl cross compilation
Date: Fri, 10 May 2019 20:46:52 +0000
Message-ID: <61250.c491425152@nixpkgs.nixlore.dev>
In-Reply-To: <61250@nixpkgs.nixlore.dev>
References: <61250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61250#issuecomment-491425152
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why this triggers mass-rebuilds for the other libcs?

Because you set `NIX_CFLAGS_COMPILE = [];` for all non-musl libc's. One possible workaround is to do
```nix
stdenv.mkDerivation ({
  pname = "foo";
  /*
  ...
  */
} // optionalAttrs stdenv.hostPlatform.isMusl {
  NIX_CFLAGS_COMPILE = [ "-Wno-error" ];
})
```
