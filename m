From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.perlldap: init at 0.65
Date: Thu, 22 Mar 2018 12:48:53 +0000
Message-ID: <37603.c375292124@nixpkgs.nixlore.dev>
In-Reply-To: <37603@nixpkgs.nixlore.dev>
References: <37603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37603#issuecomment-375292124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37603&attempt_id=0007b889-ec3e-4db2-9f76-73dfde19545e)

Attempted: smbldaptools, lbdb, openxpki, smokeping, john

Partial log (click to expand)
```
truecrypt_fmt_plug.c:314:95: error: 'num_iterations' undeclared (first use in this function)
    pbkdf2_sha512((const unsigned char*)key_buffer[i], strlen(key_buffer[i]), psalt->salt, 64, num_iterations, key, sizeof(key), 0);
                                                                                               ^~~~~~~~~~~~~~
make[1]: *** [Makefile:520: truecrypt_fmt_plug.o] Error 1
make[1]: Leaving directory '/build/john-1.8.0-jumbo-1/src'
make: *** [Makefile:185: default] Error 2
builder for '/nix/store/vgaqrzgd1d611k1as1qzcf8ypis150rr-john-1.8.0-jumbo-1.drv' failed with exit code 2
building of '/nix/store/ra2m1q0sfcl8d14q20584d9jfi4hf1lw-perl-Sys-SigAction-0.21.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/2j1i6gzg3va4sj6sflrs06b2qccdvwqx-perl-openxpki-git20150807.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2j1i6gzg3va4sj6sflrs06b2qccdvwqx-perl-openxpki-git20150807.drv', '/nix/store/vgaqrzgd1d611k1as1qzcf8ypis150rr-john-1.8.0-jumbo-1.drv' failed
```
