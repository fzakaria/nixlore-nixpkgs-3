From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using prebuilt CLR binaries?
Date: Fri, 09 Feb 2018 20:48:16 +0000
Message-ID: <34781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34781
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to run a binary built using dotnet/CLR, and when running the binary I get the following errors:
```
Failed to load ��U, error: libunwind.so.8: cannot open shared object file: No such file or directory
Failed to bind to CoreCLR at '/nix/store/2mg9396a7bgpiqk77v0j28pipnn8isc8-boxcli-1.1.1/lib/libcoreclr.so'
```
Is there a Nixpkgs package that contains libunwind.so.8? 
Doing
```shell
patchelf --set-rpath ${lib.makeLibraryPath [libunwind]} $out/lib/box
```
did not work for me. (And, looking around the package in /nix/store, I can't seem to find the `so.8` file anywhere.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34781
