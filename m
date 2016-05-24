From: "HappyEnt" <HappyEnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: Fix "libocsync.so.0 not found" error
Date: Tue, 24 May 2016 20:50:50 +0000
Message-ID: <15406.c221397197@nixpkgs.nixlore.dev>
In-Reply-To: <15406@nixpkgs.nixlore.dev>
References: <15406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15406#issuecomment-221397197
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that the cmake hook defines `MAKE_INSTALL_LIBDIR` as `$out/lib` while the owncloud-client binary expects the library to be in lib64. Possible fixes are overwriting the hook like above or adding a additional cmakeflag, so cmake figures out the library path itself

```
cmakeFlags = [
"-UCMAKE_INSTALL_LIBDIR"
]; 
```

This worked for me can somebody confirm this?
