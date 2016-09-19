From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils does not use C++ compiler on darwin
Date: Mon, 19 Sep 2016 16:08:01 +0000
Message-ID: <18729.c248037796@nixpkgs.nixlore.dev>
In-Reply-To: <18729@nixpkgs.nixlore.dev>
References: <18729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18729#issuecomment-248037796
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin: Actually the system `/usr/bin/clang` is also forgiving enough to handle this build, just not nix-clang. So maybe this should not be a distutils issue, but a clang one?
My system clang searches `/Library/Developer/CommandLineTools/usr/bin/../include/c++/v1` (when executing `/usr/bin/clang -v hellomodule.cpp`) 

`nix-clang` does not search in `/nix/store/y92riarfym1q95b5hj149d7g4w3dg9jq-libc++-3.7.1/include/c++/v1`

```
nix-shell -p python boost stdenv --pure --run "clang -v hellomodule.cpp" 2>&1 | grep c++
```

Whereas `nix-clang++` does:

```
nix-shell -p python boost stdenv --pure --run "clang++ -v hellomodule.cpp" 2>&1 | grep c++
```
