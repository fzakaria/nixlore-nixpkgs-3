From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mariadb-client depends on gcc at runtime
Date: Fri, 07 Oct 2016 20:06:48 +0000
Message-ID: <19338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19338
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

mariadb-client depends on gcc at runtime
### Steps to reproduce
``` shell
[clever@amd-nixos:~]$ nix-build '<nixpkgs>' -A mariadb.client
/nix/store/phvyvha8amcw7dm8557hkk4c66jyl6ac-mariadb-client-10.1.17-bin
[clever@amd-nixos:~]$ grep gcc result-bin/bin/mysqlbug 
COMP_CALL_INFO="CC='/nix/store/45qrn064f92kfxnjg99z39zxda671h6f-gcc-wrapper-5.4.0/bin/gcc'  CFLAGS=''  CXX='/nix/store/45qrn064f92kfxnjg99z39zxda671h6f-gcc-wrapper-5.4.0/bin/g++'  CXXFLAGS=''  LDFLAGS=''  ASFLAGS=''"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19338
