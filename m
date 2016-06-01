From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: Fix "libocsync.so.0 not found" error
Date: Wed, 01 Jun 2016 23:25:16 +0000
Message-ID: <15406.c223154369@nixpkgs.nixlore.dev>
In-Reply-To: <15406@nixpkgs.nixlore.dev>
References: <15406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15406#issuecomment-223154369
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mayeu works like a charm. thanks for your effort!

@HappyEnte 

using:

```
cmakeFlags = [
"-UCMAKE_INSTALL_LIBDIR"
]; 
```

i see this output:

```
ldd =owncloud | grep sync                                                                                                                                            /tmp/f/nixpkgs
        libowncloudsync.so.0 => /nix/store/q5hy8vrbmsc0hiqb32pmfcm7cvkyvp6k-owncloud-client-2.1.1/lib64/libowncloudsync.so.0 (0x00007fdc80ae9000)
        libocsync.so.0 => /nix/store/q5hy8vrbmsc0hiqb32pmfcm7cvkyvp6k-owncloud-client-2.1.1/lib64/owncloud/libocsync.so.0 (0x00007fdc808cf000)

```

also the `owncloud` binary works!
