From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-client: create symlinks for libmariadb
Date: Wed, 09 Oct 2019 20:10:52 +0000
Message-ID: <70879.c540170548@nixpkgs.nixlore.dev>
In-Reply-To: <70879@nixpkgs.nixlore.dev>
References: <70879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70879#issuecomment-540170548
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This `shell.nix` shows the problem that this patch addresses:
```nix
with import <nixpkgs> {};
with python27Packages;

stdenv.mkDerivation {
  name = "testPythonEnv";
  src = null;
  buildInputs = [
    python27Full
    python27Packages.virtualenv
    python27Packages.pip

    mariadb-client.dev
  ];

  shellHook = ''
    SOURCE_DATE_EPOCH=$(date +%s)  # Required for building Python wheels
    cd $(mktemp -d)
    virtualenv venv
    export PATH=$PWD/venv/bin:$PATH
    pip install --no-cache-dir mysqlclient
  '';
}
```
Without this patch, `pip install` fails to build `mysqlclient`:
```
clang -bundle -undefined dynamic_lookup build/temp.macosx-10.12-x86_64-2.7/MySQLdb/_mysql.o -L/nix/store/x5k6mxv8sa5vwj3qk2anflszirdan7aa-mariadb-client-10.3.18-dev/lib/ -L/nix/store/dk69d9l6qnvzajl7fv9drsx6ihfkl8qr-python-2.7.16/lib -lmariadb -o build/lib.macosx-10.12-x86_64-2.7/MySQLdb/_mysql.so
ld: library not found for -lmariadb
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
error: command 'clang' failed with exit status 1
```
With the patch, everything is great:
```
Collecting mysqlclient
  Downloading https://files.pythonhosted.org/packages/4d/38/c5f8bac9c50f3042c8f05615f84206f77f03db79781db841898fde1bb284/mysqlclient-1.4.4.tar.gz (86kB)
     |████████████████████████████████| 92kB 1.9MB/s 
Building wheels for collected packages: mysqlclient
  Building wheel for mysqlclient (setup.py) ... done
  Created wheel for mysqlclient: filename=mysqlclient-1.4.4-cp27-cp27mu-macosx_10_12_x86_64.whl size=54308 sha256=00b07238957214422abd7fe79505426261197a0b3e7fa9b6b1b0d60623f16d52
  Stored in directory: /private/var/folders/lv/0v7w3t1j1t70tlmtkvdnn2j00000gn/T/pip-ephem-wheel-cache-NB2NIA/wheels/a0/04/57/031b9b01df38999df7dc7f4ee998a98ecdbd2d781f73e3ffbf
Successfully built mysqlclient
Installing collected packages: mysqlclient
Successfully installed mysqlclient-1.4.4
```
