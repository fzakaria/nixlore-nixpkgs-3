From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dotnet-sdk: Get dotnet tool install working
Date: Wed, 14 Aug 2019 12:30:37 +0000
Message-ID: <66618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66618
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

######  Motivation for this change

Some dotnet packages have to be installed as tools, which does not work in the current state:
```
$ dotnet tool install  -g dotnetsay
    
Failed to create shell shim for tool 'dotnetsay': Failed to create tool shim for command 'dotnetsay': Access to the path '/home/bara/.dotnet/tools/dotnetsay' is denied.
Tool 'dotnetsay' failed to install.
```

There are multiple problems:

* [x] library path not set for `apphost` binary also fixed in 6bc3acd3b9088cd58761da9b1703b17901cca9b9
* [ ] `DOTNET_ROOT` defaults to `/user/share/dotnet`  https://github.com/dotnet/cli/issues/9114 https://github.com/dotnet/core-setup/issues/8570
       It might be possible to overwrite the string in the binary, since strings folowing it are not important, this is hacky
* [x] `apphost` must be writable, because file permissions are copied https://github.com/dotnet/cli/issues/12234 might be fixed in 3.1 by https://github.com/dotnet/core-setup/pull/8644


###### Notify maintainers

(not yet for the draft)
cc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66618
base-commit: 930659b10bc7c875fd49b1cdae21a631b429c25a
