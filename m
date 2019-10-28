From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptopp: 5.6.5 -> 8.2.0
Date: Mon, 28 Oct 2019 23:40:45 +0000
Message-ID: <72199.rc339840307@nixpkgs.nixlore.dev>
In-Reply-To: <72199.patch.82de91fe3032@nixpkgs.nixlore.dev>
References: <72199@nixpkgs.nixlore.dev> <72199.patch.82de91fe3032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72199#discussion_r339840307
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/crypto++/default.nix b/pkgs/development/libraries/crypto++/default.nix
> @@ -1,49 +1,37 @@
> [...]
> -  # prefer -fPIC and .so to .a; cryptotest.exe seems superfluous
> +  installTargets = "install-lib";
> +  installFlags = [ "LDCONF=true" ];
> +
>    postInstall = ''
> -    rm "$out"/lib/*.a -r "$out/bin"
> -    ln -sf "$out"/lib/libcryptopp.so.${version} "$out"/lib/libcryptopp.so.${majorVersion}
> +    ln -sr $out/lib/libcryptopp.so.${version} $out/lib/libcryptopp.so.${majmin}

```suggestion
    ln -sr $out/lib/libcryptopp.so.${version} $out/lib/libcryptopp.so.${majmin} $out/lib/libcryptopp.so.${stdenv.lib.versions.major version} 
```
```
44967005693312591928092448767568728501330214.drv' failed with exit code 1; last 10 log lines:
      self.run_command(cmd)
    File "/nix/store/bzf8x5kpv3x4qi09xq2grnvccakvy7gz-python-2.7.17/lib/python2.7/distutils/dist.py", line 972, in run_command
      cmd_obj.run()
    File "setup.py", line 363, in run
      test = loader.loadTestsFromName(self.test_suite)
    File "/nix/store/bzf8x5kpv3x4qi09xq2grnvccakvy7gz-python-2.7.17/lib/python2.7/unittest/loader.py", line 91, in loadTestsFromName
      module = __import__('.'.join(parts_copy))
    File "build/lib.linux-x86_64-2.7/pycryptopp/__init__.py", line 8, in <module>
      import _pycryptopp
  ImportError: libcryptopp.so.8: cannot open shared object file: No such file or directory
```
