From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing CoreCLR using script
Date: Thu, 31 Aug 2017 05:45:43 +0000
Message-ID: <28784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28784
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to see if the official coreclr script will work on NixOS but it appears not to spot installed library dependencies during run:

```
./dotnet-install.sh --shared-runtime  --install-dir ~/cli

root@nixos:~/Downloads]# ./dotnet-install.sh
ldconfig: Can't open cache file /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/etc/ld.so.cache
: No such file or directory
dotnet_install: Error: Unable to locate libunwind. Install libunwind to continue
ldconfig: Can't open cache file /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/etc/ld.so.cache
: No such file or directory
dotnet_install: Error: Unable to locate libssl. Install libssl to continue
ldconfig: Can't open cache file /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/etc/ld.so.cache
: No such file or directory
dotnet_install: Error: Unable to locate libicu. Install libicu to continue
```

See dependencies here: https://github.com/dotnet/core/blob/master/Documentation/prereqs.md
And script documentation: https://docs.microsoft.com/en-us/dotnet/core/tools/dotnet-install-script

Tried to fix by installing following libraries, but getting same errors:
* nixos.libunwind
* nixos.libressl
* nixos.icu

I'm assuming that I am getting some wrong libraries or they are on the system but the script does not know where they are.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28784
